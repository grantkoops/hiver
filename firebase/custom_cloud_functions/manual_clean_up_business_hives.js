const functions = require("firebase-functions");
const admin = require("firebase-admin");
exports.manualCleanUpBusinessHives = functions.https.onRequest(
  async (req, res) => {
    try {
      await runCleanupLogic(); // Shared logic

      res.status(200).send("Manual cleanup complete.");
    } catch (err) {
      console.error("Manual cleanup error:", err);

      res.status(500).send("Error during manual cleanup.");
    }
  },
);

async function runCleanupLogic() {
  const now = admin.firestore.Timestamp.now();

  const usersSnap = await db

    .collection("users")

    .where("isBusinessAccount", "==", true)

    .get();

  for (const userDoc of usersSnap.docs) {
    const userRef = userDoc.ref;

    const userData = userDoc.data();

    const upcomingHives = userData.business_upcoming_hives || [];

    const updatedHives = [];

    for (const hiveRef of upcomingHives) {
      try {
        const hiveSnap = await hiveRef.get();

        if (!hiveSnap.exists) continue;

        const hiveData = hiveSnap.data();

        const isRecurring = hiveData.isRecurring;

        const endDateTime = hiveData.endDateTime;

        const shouldKeep =
          isRecurring === true ||
          (endDateTime && endDateTime.toDate() > now.toDate());

        if (shouldKeep) {
          updatedHives.push(hiveRef);
        }
      } catch (error) {
        console.error(`Error processing hive ${hiveRef.id}:`, error);
      }
    }

    const oldPaths = upcomingHives.map((ref) => ref.path);

    const newPaths = updatedHives.map((ref) => ref.path);

    if (
      oldPaths.length !== newPaths.length ||
      JSON.stringify(oldPaths) !== JSON.stringify(newPaths)
    ) {
      await userRef.update({
        business_upcoming_hives: updatedHives,
      });

      console.log(`Updated user ${userRef.id}`);
    }
  }
}
