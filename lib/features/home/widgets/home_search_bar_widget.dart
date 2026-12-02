import 'package:flutter/material.dart';

   class HomeSearchBarWidget extends StatelessWidget {
     final ValueChanged<String>? onChanged;
     final VoidCallback? onFilterTap;

     const HomeSearchBarWidget({
       super.key,
       this.onChanged,
       this.onFilterTap,
     });

     @override
     Widget build(BuildContext context) {
       return Container(
         padding: const EdgeInsets.only(left: 14, right: 6, top: 6, bottom: 6),
         decoration: BoxDecoration(
           color: const Color(0xFF0B0C0E),
           borderRadius: BorderRadius.circular(999),
           border: Border.all(color: Colors.white.withOpacity(0.07)),
         ),
         child: Row(
           children: [
             const Icon(Icons.search_rounded, color: Color(0xFFA1A1AA), size: 20),
             const SizedBox(width: 8),
             Expanded(
               child: TextField(
                 onChanged: onChanged,
                 style: const TextStyle(color: Colors.white, fontSize: 13),
                 decoration: const InputDecoration(
                   hintText: 'Cari siswi atau kamar...',
                   hintStyle: TextStyle(color: Color(0xFF71717A), fontSize: 13),
                   border: InputBorder.none,
                   isDense: true,
                   contentPadding: EdgeInsets.zero,
                 ),
               ),
             ),
             GestureDetector(
               onTap: onFilterTap,
               child: Container(
                 width: 32,
                 height: 32,
                 decoration: const BoxDecoration(color: Color(0xFF1C1E24), shape: BoxShape.circle),
                 child: const Icon(Icons.tune_rounded, color: Color(0xFFD4D4D8), size: 16),
               ),
             ),
           ],
         ),
       );
     }
   }