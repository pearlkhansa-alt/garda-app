import 'package:flutter/material.dart';

   class HomeHeaderWidget extends StatelessWidget {
     final String subtitle;
     final String userName;
     final bool hasUnreadNotification;
     final VoidCallback? onHelpTap;
     final VoidCallback? onNotificationTap;

     const HomeHeaderWidget({
       super.key,
       this.subtitle = 'Keasramaan Akhwat',
       this.userName = 'Ustadzah Aisyah 👋',
       this.hasUnreadNotification = true,
       this.onHelpTap,
       this.onNotificationTap,
     });

     @override
     Widget build(BuildContext context) {
       return Row(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
         children: [
           Row(
             children: [
               Container(
                 width: 42,
                 height: 42,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   color: const Color(0xFF24262D),
                   border: Border.all(color: Colors.white.withOpacity(0.12)),
                 ),
                 alignment: Alignment.center,
                 child: const Text(
                   'UA',
                   style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
                 ),
               ),
               const SizedBox(width: 10),
               Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Text(subtitle, style: const TextStyle(color: Color(0xFFA1A1AA), fontSize: 11)),
                   const SizedBox(height: 2),
                   Text(userName, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                 ],
               ),
             ],
           ),
           Row(
             children: [
               GestureDetector(
                 onTap: onHelpTap,
                 child: Container(
                   width: 34,
                   height: 34,
                   decoration: BoxDecoration(
                     shape: BoxShape.circle,
                     color: const Color(0xFF24262D),
                     border: Border.all(color: Colors.white.withOpacity(0.06)),
                   ),
                   alignment: Alignment.center,
                   child: const Text('?', style: TextStyle(color: Color(0xFFD4D4D8), fontWeight: FontWeight.w700, fontSize: 13)),
                 ),
               ),
               const SizedBox(width: 8),
               GestureDetector(
                 onTap: onNotificationTap,
                 child: SizedBox(
                   width: 34,
                   height: 34,
                   child: Stack(
                     alignment: Alignment.center,
                     children: [
                       const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 23),
                       if (hasUnreadNotification)
                         Positioned(
                           top: 6,
                           right: 6,
                           child: Container(
                             width: 9,
                             height: 9,
                             decoration: BoxDecoration(
                               color: const Color(0xFF1759E6),
                               shape: BoxShape.circle,
                               border: Border.all(color: const Color(0xFF141414), width: 1.8),
                             ),
                           ),
                         ),
                     ],
                   ),
                 ),
               ),
             ],
           ),
         ],
       );
     }
   }