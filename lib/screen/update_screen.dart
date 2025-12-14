import 'package:flutter/material.dart';
import 'package:todoapp/assets/App_color.dart/app_colors.dart';
import 'package:todoapp/widgets/custum_bu.dart';
import 'package:todoapp/widgets/globle_list.dart';

class update_screen extends StatefulWidget {
  final int index;
  final VoidCallback onTaskUpdated;
  
  const update_screen({
    super.key,
    required this.index,
    required this.onTaskUpdated,
  });
  @override
  State<update_screen> createState() => _TodoState();
}

class _TodoState extends State<update_screen> {
  late TextEditingController titleController;

  late TextEditingController detailController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController = TextEditingController(text: items[widget.index]['title']);
    detailController = TextEditingController(text: items[widget.index]['dettail']);
  }

  @override
  void dispose() {
    titleController.dispose();
    detailController.dispose();
    super.dispose();
  }

  late double height;
  late double width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    final bool isTablet = width > 600;
    final bool isDesktop = width > 900;
    final double titleFontSize = isDesktop ? 28 : isTablet ? 26 : 24;
    final double headerHeight = isDesktop ? height * 0.08 : isTablet ? height * 0.075 : height * 0.074;
    final double horizontalPadding = isDesktop ? width * 0.15 : isTablet ? width * 0.1 : 35.0;
    final double verticalPadding = isDesktop ? height * 0.03 : isTablet ? height * 0.025 : 22.0;
    final double spacing = isDesktop ? 30 : isTablet ? 25 : 20;
    final double buttonHeight = isDesktop ? height * 0.08 : isTablet ? height * 0.075 : height * 0.069;
    final double buttonWidth = isDesktop ? width * 0.6 : isTablet ? width * 0.7 : width * 0.9;
    final double textFontSize = isDesktop ? 18 : isTablet ? 16 : 16;
    final double headerPaddingLeft = isDesktop ? width * 0.2 : isTablet ? width * 0.15 : 103.0;

    return Scaffold(
        appBar: AppBar(
          backgroundColor: App_colors.Appbar_color,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                color: App_colors.Appbar_color,
                width: double.infinity,
                height: headerHeight,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: headerPaddingLeft, 
                        top: isDesktop ? 25 : isTablet ? 20 : 17
                      ),
                      child: Text(
                        'Edit Task',
                        style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Jost',
                            fontSize: titleFontSize),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding, 
                  vertical: verticalPadding
                ),
                child: TextFormField(
                  controller: titleController,
                  style: TextStyle(fontSize: textFontSize),
                  decoration: InputDecoration(
                      hintText: 'Title',
                      hintStyle:
                          TextStyle(color: App_colors.textfield_text_color)),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding, 
                  vertical: verticalPadding
                ),
                child: TextFormField(
                  controller: detailController,
                  style: TextStyle(fontSize: textFontSize),
                  maxLines: null,
                  minLines: 3,
                  decoration: InputDecoration(
                      hintText: 'Detail',
                      hintStyle:
                          TextStyle(color: App_colors.textfield_text_color)),
                ),
              ),
              SizedBox(height: spacing),
              Custum_Button(
                height: buttonHeight,
                widh: buttonWidth,
                onTap: () {
                  if (titleController.text.isNotEmpty &&
                      detailController.text.isNotEmpty) {
                    // Update the existing item in the list
                    items[widget.index]['title'] = titleController.text;
                    items[widget.index]['dettail'] = detailController.text;

                    // Call the callback to refresh the parent widget
                    widget.onTaskUpdated();

                    // Close the screen
                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: App_colors.Appbar_color,
                        content: const Text('Please fill in both fields'),
                      ),
                    );
                  }
                },
                buttonTitle: 'Update Task',
              ),
              
            ],
          ),
        ));
  }
}
