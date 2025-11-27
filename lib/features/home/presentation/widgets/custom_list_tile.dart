import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';
import 'package:kashf_alhisabat_app/core/widgets/buttons/secondary_button_app.dart';

class CustomListTile extends StatelessWidget {
  final bool isCollapsed;
  final IconData icon;
  final String title;
  final int infoCount;

  const CustomListTile({
    super.key,
    required this.isCollapsed,
    required this.icon,
    required this.title,
    required this.infoCount,
  });

  @override
  Widget build(BuildContext context) {
    return SecondaryButtonApp(
      onPressed: () {},
      text: '',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        width: isCollapsed ? getScreenWidth(300) : getScreenWidth(80),
        height: getScreenHeight(40),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      icon,
                      color: context.colors.bgPrimaryColor,
                      size: getFontSize(20),
                    ),
                    if (infoCount > 0)
                      Positioned(
                        right: getScreenWidth(-5),
                        top: getScreenHeight(-5),
                        child: Container(
                          height: getScreenHeight(10),
                          width: getScreenWidth(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              SizeConfig.defaultRadius(size: 10),
                            ),
                            color: context.colors.errorColor,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (isCollapsed)
              Expanded(
                flex: 4,
                child: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(color: context.colors.bgPrimaryColor),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (infoCount > 0)
                      Expanded(
                        flex: 2,
                        child: Container(
                          width: getScreenWidth(20),
                          height: getScreenHeight(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              SizeConfig.defaultRadius(size: 20),
                            ),
                            color: context.colors.secondaryColor,
                          ),
                          child: Center(
                            child: Text(
                              infoCount.toString(),
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            if (isCollapsed)
              Expanded(
                flex: 1,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: context.colors.bgPrimaryColor,
                  size: getFontSize(13),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
// class CustomListTile extends StatelessWidget {
//   final bool isCollapsed;
//   final IconData icon;
//   final String title;
//   final IconData? doHaveMoreOptions;
//   final int infoCount;

//   const CustomListTile({
//     super.key,
//     required this.isCollapsed,
//     required this.icon,
//     required this.title,
//     this.doHaveMoreOptions,
//     required this.infoCount,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       splashColor: Colors.red,
//       hoverColor: Colors.green,
//       onTap: () {},
//       child: Material(
//         // color: context.colors.primaryColor,
//         color: Colors.transparent,
//         // clipBehavior: Clip.none,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 500),
//           width: isCollapsed ? getScreenWidth(300) : getScreenWidth(80),
//           height: getScreenHeight(40),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Center(
//                   child: Stack(
//                     clipBehavior: Clip.none,
//                     children: [
//                       Icon(icon, color: Colors.white),
//                       if (infoCount > 0)
//                         Positioned(
//                           right: -5,
//                           top: -5,
//                           child: Container(
//                             height: 10,
//                             width: 10,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(10),
//                               color: Colors.red,
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//               if (isCollapsed) const SizedBox(width: 10),
//               if (isCollapsed)
//                 Expanded(
//                   flex: 4,
//                   child: Row(
//                     children: [
//                       Expanded(
//                         flex: 4,
//                         child: Text(
//                           title,
//                           style: const TextStyle(color: Colors.white),
//                           maxLines: 1,
//                           overflow: TextOverflow.clip,
//                         ),
//                       ),
//                       if (infoCount > 0)
//                         Expanded(
//                           flex: 2,
//                           child: Container(
//                             margin: const EdgeInsets.only(left: 10),
//                             width: 20,
//                             height: 20,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                               color: Colors.purple[200],
//                             ),
//                             child: Center(
//                               child: Text(
//                                 infoCount.toString(),
//                                 style: const TextStyle(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               if (isCollapsed) const Spacer(),
//               if (isCollapsed)
//                 Expanded(
//                   flex: 1,
//                   child:
//                       doHaveMoreOptions != null
//                           ? IconButton(
//                             icon: Icon(
//                               doHaveMoreOptions,
//                               color: Colors.white,
//                               size: 12,
//                             ),
//                             onPressed: () {},
//                           )
//                           : const Center(),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
