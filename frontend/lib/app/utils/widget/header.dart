import 'package:flutter/material.dart';

import '../style/AppColors.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Padding(
        padding: const EdgeInsets.only(left: 40, right: 40, top: 10),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aplikasi Gudang',
                  style: TextStyle(fontSize: 30, color: Appcolors.primaryText),
                ),
                Text(
                  'Kelola Data Gudang',
                  style: TextStyle(fontSize: 16, color: Appcolors.primaryText),
                ),
              ],
            ),
            const Spacer(),
            const Icon(
              Icons.warehouse_outlined,
              color: Appcolors.primaryText,
              size: 30,
            ),
          ],
        ),
      ),
    );
  }
}
