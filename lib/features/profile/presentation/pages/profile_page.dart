import 'package:career_flow/cors/theme/theme_cubit.dart';
import 'package:career_flow/cors/widgets/app_elevated_button.dart';
import 'package:career_flow/cors/widgets/page_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeBloc = context.read<ThemeCubit>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageTitle(title: "Profile Page"),
            Gap(20),
            // user name card
            _buildUsersCard(context),
            Gap(20),

            // settings card
            _buildSettingsCard(context),
            Gap(20),

            // support card
            _buildSupportCard(context),
            Gap(40),
            // logout
            SizedBox(
              width: double.infinity,
              child: AppElevatedButton(
                onPressed: () {},
                text: "Logout",
                bgColor: theme.colorScheme.error,
                height: 60,
              ),
            ),
            Gap(40),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportCard(BuildContext context) {
    final theme = Theme.of(context);
    return _cardContainer(
      theme,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SizedBox(
            child: Text(
              "Support",
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),

          // help center
          Gap(10),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: theme.colorScheme.onError,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              onTap: () {},
              contentPadding: EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 20,
              ),
              leading: Icon(
                Iconsax.warning_2,
                color: theme.colorScheme.onSurface,
              ),
              title: Text(
                "Help Center",
                style: theme.textTheme.titleMedium!.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              trailing: Icon(
                Iconsax.arrow_right_3,
                size: 18,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),

          // about
          Gap(10),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: theme.colorScheme.onError,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              onTap: () {},
              contentPadding: EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 20,
              ),
              leading: Icon(
                Iconsax.warning_2,
                color: theme.colorScheme.onSurface,
              ),
              title: Text(
                "About",
                style: theme.textTheme.titleMedium!.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              trailing: Icon(
                Iconsax.arrow_right_3,
                size: 18,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard(BuildContext context) {
    final theme = Theme.of(context);
    return _cardContainer(
      theme,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            child: Text(
              "Settings",
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          Gap(10),
          // settings list
          ListView(
            shrinkWrap: true,
            children: [
              // dark mode
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.onError,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onInverseSurface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Iconsax.moon,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  title: Text(
                    "Dark Mode",
                    style: theme.textTheme.titleMedium!.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  trailing: Switch(
                    activeThumbColor: theme.colorScheme.primary,
                    value: context.read<ThemeCubit>().isDark,
                    onChanged: (value) {
                      context.read<ThemeCubit>().toggleTheme();
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUsersCard(BuildContext context) {
    final theme = Theme.of(context);
    return _cardContainer(
      theme,
      Column(
        children: [
          Row(
            children: [
              // users name initials
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Center(
                  child: Text(
                    "AB",
                    style: theme.textTheme.titleLarge!.copyWith(
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
              Gap(20),
              // users name and email
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "John Doe",
                    style: theme.textTheme.titleLarge!.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    "john.doe@example.com",
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ],
          ),
          Gap(20),
          // edit button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: theme.colorScheme.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text("Edit Profile"),
            ),
          ),
        ],
      ),
    );
  }

  Container _cardContainer(ThemeData theme, Widget child) {
    return Container(
      padding: EdgeInsets.all(20),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
        ),
      ),
      child: child,
    );
  }
}
