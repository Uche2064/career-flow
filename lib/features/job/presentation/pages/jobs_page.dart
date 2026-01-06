import 'package:career_flow/cors/widgets/app_elevated_button.dart';
import 'package:career_flow/cors/widgets/app_text_fied.dart';
import 'package:career_flow/cors/widgets/page_title.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';

class JobsPage extends StatelessWidget {
  const JobsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      // appBar: AppBar(title: PageTitle(title: 'Jobs Page')),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        elevation: 2,
        tooltip: 'Add Job',

        onPressed: () {},
        child: Icon(Iconsax.add),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // search bar
              _buildSearchBar(context),
              Gap(20),
              // jobs list
              _buildJobsList(context),
              Gap(40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final searchController = TextEditingController();
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.onError,
        borderRadius: BorderRadius.circular(12),
      ),
      child: AppTextFied(
        controller: searchController,
        obscureText: false,
        hintText: "Search for Job title, Keyword or Company",
        leading: Icon(
          Iconsax.search_status,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  Widget _buildJobsList(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.onError,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.separated(
        addAutomaticKeepAlives: false,
        itemCount: 10,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => _buildJobListCard(theme),
        separatorBuilder: (context, index) => Gap(20),
      ),
    );
  }

  Container _buildJobListCard(ThemeData theme) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: _buildJobListCardItem(theme),
    );
  }

  Column _buildJobListCardItem(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Job Title', style: theme.textTheme.titleLarge),
            Gap(8),
            Icon(Iconsax.bookmark_2, color: Colors.grey),
          ],
        ),
        Gap(8),
        // company
        Text('Company', style: theme.textTheme.bodyMedium),
        Gap(16),

        // location , time, salary
        Row(
          children: [
            Row(
              children: [
                // location icon
                Icon(Iconsax.location, size: 16, color: Colors.grey),
                Gap(8),
                Text('San Francisco, CA', style: theme.textTheme.bodySmall),
              ],
            ),
            Gap(8),
            Row(
              children: [
                Icon(Iconsax.clock, size: 16, color: Colors.grey),
                Gap(8),
                Text('Full-time', style: theme.textTheme.bodySmall),
              ],
            ),
            Gap(8),
            Row(
              children: [
                Icon(Iconsax.money, size: 16, color: Colors.grey),
                Gap(8),
                Text("\$120k - \$160k", style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ),
        Gap(16),
        // saved date and apply button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // saved date
            Text('Saved on 2022-01-01', style: theme.textTheme.bodyMedium),
            Gap(8),
            // apply button
            AppElevatedButton(
              width: 120,
              onPressed: () {},
              text: 'Apply Now',
              textStyle: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
