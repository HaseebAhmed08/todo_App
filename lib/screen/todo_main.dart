
import 'package:flutter/material.dart';
import 'package:flutter_svg_image/flutter_svg_image.dart';
import 'package:todoapp/assets/App_color.dart/app_colors.dart';
import 'package:todoapp/screen/add_screen.dart';
import 'package:todoapp/screen/update_screen.dart';
import 'package:todoapp/widgets/globle_list.dart';

class Todo extends StatefulWidget {
  const Todo({super.key});

  @override
  State<Todo> createState() => _TodoState();
}

class _TodoState extends State<Todo> {
  late double height;
  late double width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    final bool isTablet = width > 600;
    final bool isDesktop = width > 900;
    final double appBarHeight = isDesktop ? height * 0.08 : isTablet ? height * 0.07 : height * 0.1;
    final double titleFontSize = isDesktop ? 28 : isTablet ? 26 : 24;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: App_colors.Appbar_color,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Add_screen(
                onTaskAdded: (newTask) {
                  setState(() {
                    items.add(newTask);
                  });
                },
              ),
            ),
          );
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      backgroundColor: const Color(0xffD6D7EF),
      appBar: AppBar(
        toolbarHeight: appBarHeight,
        backgroundColor: App_colors.Appbar_color,
        title: Padding(
          padding: EdgeInsets.only(
            left: isDesktop ? width * 0.02 : isTablet ? 15 : 19, 
            top: isDesktop ? 20 : isTablet ? 35 : 40.0
          ),
          child: Text(
            'TODO APP',
            style: TextStyle(
                color: Colors.white, 
                fontFamily: 'Jost', 
                fontSize: titleFontSize),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(
              right: isDesktop ? width * 0.02 : isTablet ? 15 : 21, 
              top: isDesktop ? 20 : isTablet ? 35 : 40
            ),
            child: Image(
              image: SvgImage.asset('lib/assets/tileImages/claender.svg'),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final bool isTablet = width > 600;
                    final bool isDesktop = width > 900;
                    final double itemPadding = isDesktop ? width * 0.05 : isTablet ? width * 0.03 : 7.0;
                    final double cardPadding = isDesktop ? 16.0 : isTablet ? 12.0 : 8.0;
                    final double textFontSize = isDesktop ? 15 : isTablet ? 14 : 13;
                    final double detailFontSize = isDesktop ? 14 : isTablet ? 13 : 12;
                    final double iconSize = isDesktop ? 28 : isTablet ? 26 : 24;
                    final double borderRadius = isDesktop ? 20 : isTablet ? 18 : 15;
                    
                    return Padding(
                      padding: EdgeInsets.only(
                        top: isDesktop ? 20 : isTablet ? 18 : 15, 
                        left: itemPadding, 
                        right: itemPadding
                      ),
                      child: Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(borderRadius),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(borderRadius),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(cardPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: isDesktop ? 20 : isTablet ? 18 : 15, 
                                          left: isDesktop ? 16 : isTablet ? 14 : 11, 
                                          right: isDesktop ? 12 : isTablet ? 10 : 8
                                        ),
                                        child: Text(
                                          'Title: ${items[index]['title']}',
                                          style: TextStyle(
                                              fontSize: textFontSize,
                                              color: App_colors.tile_text_colors,
                                              fontFamily: 'Jost',
                                              fontWeight: FontWeight.bold),
                                          softWrap: true,
                                          overflow: TextOverflow.visible,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: isDesktop ? 12 : isTablet ? 10 : 8, 
                                          left: isDesktop ? 16 : isTablet ? 14 : 11, 
                                          bottom: isDesktop ? 20 : isTablet ? 18 : 15, 
                                          right: isDesktop ? 12 : isTablet ? 10 : 8
                                        ),
                                        child: Text(
                                          'Detail: ${items[index]['dettail']}',
                                          style: TextStyle(fontSize: detailFontSize),
                                          softWrap: true,
                                          overflow: TextOverflow.visible,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                        iconSize: iconSize,
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    update_screen(
                                                      index: index,
                                                      onTaskUpdated: () {
                                                        setState(() {});
                                                      },
                                                    )),
                                          );
                                        },
                                        icon: Icon(
                                          Icons.edit,
                                          color: App_colors.Appbar_color,
                                        )),
                                    IconButton(
                                        iconSize: iconSize,
                                        onPressed: () {
                                          setState(() {
                                            items.removeAt(index);
                                          });
                                        },
                                        icon: Icon(
                                          Icons.delete,
                                          color: App_colors.Appbar_color,
                                        ))
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}


















































// import 'package:flutter/material.dart';
// import 'package:flutter_svg_image/flutter_svg_image.dart';
// import 'package:todoapp/assets/App_color.dart/app_colors.dart';
// import 'package:todoapp/screen/add_screen.dart';
// import 'package:todoapp/widgets/globle_list.dart';

// class Todo extends StatefulWidget {

//   const Todo({super.key,});
//   @override
//   State<Todo> createState() => _TodoState();
// }

// class _TodoState extends State<Todo> {
//   late double height;
//   late double width;

//   @override
//   Widget build(BuildContext context) {
//     height = MediaQuery.of(context).size.height;
//     width = MediaQuery.of(context).size.width;

//     return Scaffold(
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: App_colors.Appbar_color,
//         onPressed: () {
//           Navigator.push(context,
//               MaterialPageRoute(builder: (context) => const Add_screen()));
//         },
//         child: const Icon(
//           Icons.add,
//           color: Colors.white,
//         ),
//       ),
//       backgroundColor: const Color(0xffD6D7EF),
//       appBar: AppBar(
//         toolbarHeight: 118.0,
//         backgroundColor: App_colors.Appbar_color,
//         title: const Padding(
//           padding: EdgeInsets.only(left: 19, top: 40.0),
//           child: Text(
//             'TODO APP',
//             style: TextStyle(
//                 color: Colors.white, fontFamily: 'Jost', fontSize: 24),
//           ),
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 21, top: 40),
//             child: Image(
//               image: SvgImage.asset('lib/assets/tileImages/claender.svg'),
//             ),
//           )
//         ],
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView.builder(
//                   itemCount:items.length,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.only(top: 15, left: 7, right: 7),
//                       child: Card(
//                         elevation: 5, // Elevation for the Card
//                         shape: RoundedRectangleBorder(
//                           borderRadius:
//                               BorderRadius.circular(15), // Border radius for Card
//                         ),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: App_colors.tile_iconcolor, // Background color
//                             borderRadius: BorderRadius.circular(
//                                 15), // Border radius for ListTile
//                           ),
//                           child: ListTile(
//                             title: Padding(
//                               padding: EdgeInsets.only(top: 15, left: 19),
//                               child: Text(
//                                 'Title: ${items[index]['title']}',
//                                 style: TextStyle(
//                                     fontSize: 13,
//                                     color: App_colors.tile_text_colors,
//                                     fontFamily: 'Jost',
//                                     fontWeight: FontWeight.bold),
//                               ),
//                             ),
//                             subtitle: Padding(
//                               padding: EdgeInsets.only(left: 19),
//                               child: Text('Detail: ${items[index]['dettail']}'),
//                             ),
//                             // trailing: Row(
//                             //   mainAxisAlignment: MainAxisAlignment.end,
//                             //   mainAxisSize: MainAxisSize.min,
//                             //   children: [
//                             //    IconButton(onPressed: (){
//                             // Navigator.pushNamed(context,'/lib/screen/update_screen.dart');
//                             //    }, icon:Icon(Icons.edit)),
//                             //    IconButton(onPressed: (){
//                             //     setState(() {
//                             //       items.removeAt(index);
//                             //     });

//                             //    }, icon:Icon(Icons.delete))
//                             //    ],
//                             // ),
//                           ),
//                         ),
//                       ),
//                     );
//                   }),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
