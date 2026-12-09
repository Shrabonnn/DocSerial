import 'package:doctor_queue/utils/app_sizes.dart';
import 'package:doctor_queue/view/admin/staff/staff_list.dart';
import 'package:doctor_queue/widget/app_top_bar.dart';
import 'package:flutter/material.dart';

/// A25 · Staff as its own page — opens from the admin profile.
class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: 'Staff'),
            Expanded(
              child: SingleChildScrollView(padding: AppSizes.pagePadding, child: StaffList()),
            ),
          ],
        ),
      ),
    );
  }
}