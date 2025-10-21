import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'filter_button_model.dart';
export 'filter_button_model.dart';

class FilterButtonWidget extends StatefulWidget {
  const FilterButtonWidget({
    super.key,
    int? buttonSize,
    int? iconSize,
  })  : this.buttonSize = buttonSize ?? 45,
        this.iconSize = iconSize ?? 24;

  final int buttonSize;
  final int iconSize;

  @override
  State<FilterButtonWidget> createState() => _FilterButtonWidgetState();
}

class _FilterButtonWidgetState extends State<FilterButtonWidget> {
  late FilterButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FilterButtonModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterFlowIconButton(
      borderColor: Colors.transparent,
      borderRadius: 8.0,
      buttonSize: widget.buttonSize.toDouble(),
      fillColor: FlutterFlowTheme.of(context).primary,
      icon: Icon(
        Icons.filter_list,
        color: FlutterFlowTheme.of(context).info,
        size: widget.iconSize.toDouble(),
      ),
      onPressed: () {
        print('IconButton pressed ...');
      },
    );
  }
}
