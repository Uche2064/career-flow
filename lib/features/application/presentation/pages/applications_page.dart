import 'package:career_flow/cors/utils/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';

class ApplicationsPage extends StatefulWidget {
  const ApplicationsPage({super.key});

  @override
  State<ApplicationsPage> createState() => _ApplicationsPageState();
}

class _ApplicationsPageState extends State<ApplicationsPage> {
  int _filterIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // filters
              _buildFilters(context),
              Gap(20),
              // applications list
              _buildApplicationsList(context),
              Gap(40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilters(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ListView.separated(
        addAutomaticKeepAlives: false,
        itemCount: 10,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => Gap(10),
        itemBuilder: (context, index) => _buildFilterItem(theme, index),
      ),
    );
  }

  Widget _buildFilterItem(ThemeData theme, int index) {
    return InkWell(
      onTap: () {
        setState(() {
          _filterIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        decoration: BoxDecoration(
          color: index == _filterIndex
              ? theme.colorScheme.primary
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
          ),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
              blurRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Filter', style: theme.textTheme.titleSmall),
            Gap(6),
            Text("($index)", style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildApplicationsList(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      child: ListView.separated(
        addAutomaticKeepAlives: false,
        itemCount: 10,
        shrinkWrap: true,
        separatorBuilder: (context, index) => Gap(20),
        itemBuilder: (context, index) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
            ),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                blurRadius: 2,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: _buildApplicationListItem(context),
        ),
      ),
    );
  }

  Widget _buildApplicationListItem(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        // job title and company name
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Job Title', style: theme.textTheme.titleLarge),
                Gap(6),
                Text('Company Name', style: theme.textTheme.bodyMedium),
              ],
            ),
            Gap(8),
            Icon(Iconsax.arrow_right_3, size: 16, color: theme.iconTheme.color),
          ],
        ),
        Gap(12),
        // status and application date
        Row(
          children: [
            // status
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: HelperFunctions.getJobApplicationStatusColor('applied'),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                'Applied',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            Gap(8),
            // application date
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    Iconsax.calendar_2,
                    size: 16,
                    color: theme.iconTheme.color,
                  ),
                  Gap(6),
                  Text("Applied on", style: theme.textTheme.bodyMedium),
                  Gap(6),
                  Text(
                    HelperFunctions.dateFormatter(DateTime.now()),
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
