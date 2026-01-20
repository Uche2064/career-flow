import 'package:career_flow/cors/utils/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // greeting card
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${HelperFunctions.timeOfDay()} John 👋',
                      style: theme.textTheme.titleLarge,
                    ),
                    Gap(8),
                    Text(
                      "Keep pushing forward. Your next opportunity is just around the corner.",
                      style: theme.textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
              Gap(20),

              // stats cards (horizontal)
              GridView.builder(
                shrinkWrap: true,
                addAutomaticKeepAlives: false,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 92,
                ),
                itemCount: 4,
                itemBuilder: (context, index) => _statsCards(
                  context: context,
                  count: 10,
                  title: 'Applied Jobs',
                  icon: Iconsax.briefcase,
                  color: HelperFunctions.getJobApplicationStatusColor(
                    'applied',
                  ),
                ),
              ),

              Gap(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Applications',
                    style: theme.textTheme.titleMedium,
                  ),
                  InkWell(
                    child: Row(
                      children: [
                        Text(
                          "See All",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        Gap(8),
                        Icon(
                          Iconsax.arrow_right,
                          size: 20,
                          color: theme.colorScheme.primary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(20),
              // recent application list, sorted by date
              _recentApplicationList(context),
              Gap(40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recentApplicationList(BuildContext context) {
    return ListView.separated(
      addAutomaticKeepAlives: false,
      itemCount: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => Gap(20),
      itemBuilder: (context, index) => _recentApplicationCard(
        context: context,
        jobTitle: 'Job Title',
        company: 'Company',
        location: 'Location',
        date: DateTime.now(),
        status: 'Applied',
      ),
    );
  }

  Widget _recentApplicationCard({
    required BuildContext context,
    required String jobTitle,
    required String company,
    required String location,
    required DateTime date,
    required String status,
  }) {
    final theme = Theme.of(context);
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
            color: theme.colorScheme.onSecondary.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(jobTitle, style: theme.textTheme.titleMedium),
              Gap(8),
              Icon(Iconsax.arrow_right_3, size: 18, color: Colors.grey),
            ],
          ),
          // company & location
          RichText(
            text: TextSpan(
              children: [
                TextSpan(text: company, style: theme.textTheme.bodyMedium),
                TextSpan(text: ', ', style: theme.textTheme.bodyMedium),
                TextSpan(text: location, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          Gap(8),
          // date
          Row(
            children: [
              // status
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: HelperFunctions.getJobApplicationStatusColor(status),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  status,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
              Gap(8),
              // date
              Text(
                HelperFunctions.dateFormatter(date),
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statsCards({
    required BuildContext context,
    required int count,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey),
          ),
          Gap(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                count.toString(),
                style: theme.textTheme.headlineLarge?.copyWith(color: color),
              ),
              Gap(4),
              Icon(icon, color: color),
            ],
          ),
        ],
      ),
    );
  }
}
