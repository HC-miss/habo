import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/colors.dart';

class ColorIcon extends StatefulWidget {
  final Color color;
  final IconData icon;
  final Color defaultColor;
  final Function onPicked;

  const ColorIcon({
    super.key,
    required this.color,
    required this.icon,
    required this.defaultColor,
    required this.onPicked,
  });

  @override
  State<ColorIcon> createState() => _ColorIconState();
}

class _ColorIconState extends State<ColorIcon> {
  late Color tempColor;

  @override
  void initState() {
    super.initState();
    tempColor = widget.color.withOpacity(1);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0),
      child: Material(
        color: tempColor,
        borderRadius: BorderRadius.circular(10),
        elevation: 2,
        shadowColor: Theme.of(context).colorScheme.shadow,
        child: SizedBox.square(
          dimension: 32,
          child: IconButton(
            onPressed: () {
              // Get.dialog(widgetwidgetwidget)
              // Get.defaultDialog(widgetwidgetwidget)
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return StatefulBuilder(
                    builder: (BuildContext context, StateSetter setState) {
                      return AlertDialog(
                        content: SingleChildScrollView(
                          child: HueRingPicker(
                            pickerColor: tempColor,
                            onColorChanged: (color) {
                              setState(() {
                                tempColor = color;
                              });
                            },
                          ),
                        ),
                        actionsAlignment: MainAxisAlignment.spaceBetween,
                        actions: <Widget>[
                          // 取消
                          ElevatedButton(
                            style: ButtonStyle(
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                              ),
                              foregroundColor:
                                  const WidgetStatePropertyAll<Color>(
                                    Colors.white,
                                  ),
                              backgroundColor: WidgetStatePropertyAll<Color>(
                                Colors.grey,
                              ),
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              AppLocalizations.of(context)?.cancel ?? 'Cancel',
                            ),
                          ),
                          // 重置
                          ElevatedButton(
                            style: ButtonStyle(
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                              ),
                              foregroundColor:
                                  const WidgetStatePropertyAll<Color>(
                                    Colors.white,
                                  ),
                              backgroundColor: WidgetStatePropertyAll<Color>(
                                widget.defaultColor,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                tempColor = widget.defaultColor;
                              });
                            },
                            child: Text(
                              AppLocalizations.of(context)?.reset ?? 'Reset',
                            ),
                          ),
                          // 完成
                          ElevatedButton(
                            style: ButtonStyle(
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                              ),
                              foregroundColor:
                                  const WidgetStatePropertyAll<Color>(
                                    Colors.white,
                                  ),
                              backgroundColor:
                                  const WidgetStatePropertyAll<Color>(
                                    AppColors.primary,
                                  ),
                            ),
                            onPressed: () {
                              widget.onPicked(tempColor);
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              AppLocalizations.of(context)?.done ?? 'Done',
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
            icon: Icon(widget.icon, size: 16),
            color: Colors.white,
            splashColor: Colors.transparent,
          ),
        ),
      ),
    );
  }
}
