/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

const { onSchedule } = require("firebase-functions/v2/scheduler");
const { onRequest } = require("firebase-functions/v2/https");
const admin = require("firebase-admin");
const dayjs = require("dayjs");
const utc = require("dayjs/plugin/utc");
const weekday = require("dayjs/plugin/weekday");
const isSameOrAfter = require("dayjs/plugin/isSameOrAfter");
const isSameOrBefore = require("dayjs/plugin/isSameOrBefore");

dayjs.extend(utc);
dayjs.extend(weekday);
dayjs.extend(isSameOrAfter);
dayjs.extends(isSameOrBefore);

const db = admin.firestore();

const dayMap = {
  sunday: 0,
  monday: 1,
  tuesday: 2,
  wednesday: 3,
  thursday: 4,
  friday: 5,
  saturday: 6,
};

// Reusable logic
const rollOverHives = async () => {
  const now = dayjs().utc();

  const snapshot = await db
    .collection("hives")
    .where("isRecurring", "==", true)
    .get();

  for (const doc of snapshot.docs) {
    const data = doc.data();

    const endDateTime = dayjs(data.endDateTime.toDate()).utc();
    if (endDateTime.isAfter(now)) continue;

    const recurrence = (data.recurrenceInfo?.recurs || "").toLowerCase();
    const recursOnRaw = data.recurrenceInfo?.recursOn;
    if (!recursOnRaw) continue;

    const startDateTime = dayjs(data.startDateTime.toDate()).utc();
    const durationMinutes =
      parseInt(data.durationHour || "0") * 60 +
      parseInt(data.durationMinute || "0");

    let newStart, newEnd;

    if (recurrence === "weekly") {
      const targetDay = recursOnRaw.toLowerCase();
      const targetDayIndex = dayMap[targetDay];
      if (targetDayIndex === undefined) continue;

      newStart = now.startOf("day").weekday(targetDayIndex);
      if (newStart.isSameOrBefore(now)) {
        newStart = newStart.add(1, "week");
      }

      newStart = newStart
        .hour(startDateTime.hour())
        .minute(startDateTime.minute());
    } else if (recurrence === "monthly") {
      const dayOfMonth = parseInt(recursOnRaw, 10);
      if (isNaN(dayOfMonth) || dayOfMonth < 1 || dayOfMonth > 31) continue;

      let candidate = now.add(1, "month").startOf("month").date(dayOfMonth);
      if (candidate.month() !== now.add(1, "month").month()) {
        candidate = candidate.add(1, "month").startOf("month").date(dayOfMonth);
      }

      newStart = candidate
        .hour(startDateTime.hour())
        .minute(startDateTime.minute());
    } else if (recurrence === "daily") {
      newStart = startDateTime
        .add(1, "day")
        .hour(startDateTime.hour())
        .minute(startDateTime.minute());
    } else {
      continue;
    }

    newEnd = newStart.add(durationMinutes, "minute");

    await db
      .collection("hives")
      .doc(doc.id)
      .update({
        startDateTime: admin.firestore.Timestamp.fromDate(newStart.toDate()),
        endDateTime: admin.firestore.Timestamp.fromDate(newEnd.toDate()),
      });

    console.log(`Hive ${doc.id} rolled over to ${newStart.format()}`);
  }
};

// Scheduled version
exports.rollOverRecurringHives = onSchedule(
  "every day 01:00",
  async (event) => {
    await rollOverHives();
  },
);

// HTTP version for FlutterFlow
exports.rollOverRecurringHivesHttp = onRequest(async (req, res) => {
  try {
    await rollOverHives();
    res.status(200).send("Hives successfully rolled over.");
  } catch (err) {
    console.error(err);
    res.status(500).send("Error during rollover.");
  }
});
