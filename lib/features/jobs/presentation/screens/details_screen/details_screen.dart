import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/providers/launcher_context_provider.dart';
import 'package:top_jobs_flutter/features/shared/components/components.dart';
import 'package:top_jobs_flutter/features/shared/helpers/extensions/date_time_extension.dart';

import '../../../../../core/launch/strategies/strategies.dart';
import '../../../../../core/launch/url_launcher_impl.dart';

class DetailsScreen extends ConsumerWidget {
  const DetailsScreen(this.jobEntity, {super.key});

  final AdvertisementJobEntity jobEntity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff1f2021),
        title: CustomText("Voltar", fontSize: 24),

        actions: [
          Icon(Icons.access_time),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomText(DateTime.now().format()),
          ),
        ],
        centerTitle: false,
      ),

      body: Column(
        spacing: 20,
        children: [
          Header(jobEntity: jobEntity),
          Tags(jobEntity: jobEntity),

          CustomTextWithBackground(
            description: jobEntity.description,
            color: Color(0xff1f2021),
          ),
          Spacer(flex: 3),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FilledButton.icon(
              onPressed: () {
                ref
                    .read(launcherContextPProvider.notifier)
                    .configureStrategy(jobEntity.contactType);

                ref
                    .read(launcherContextPProvider.notifier)
                    .launch(jobEntity.contact);
              },
              label: CustomText("Aplicar"),

              icon: Icon(Icons.arrow_upward_outlined, size: 25),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}

class Tags extends StatelessWidget {
  const Tags({super.key, required this.jobEntity});

  final AdvertisementJobEntity jobEntity;
  IconData buildContactWidget(String contactType) {
    switch (contactType) {
      case "link":
        return Icons.link;
      case "phone":
        return Icons.phone;
      case "email":
        return Icons.email_outlined;
      default:
        return Icons.phone;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Color(0xff1f2021),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(jobEntity.location),
                CustomText(jobEntity.level),
                CustomText(jobEntity.contractType),
                Icon(
                  buildContactWidget(jobEntity.contactType),
                  color: Colors.white,
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  jobEntity.tags
                      .map((tag) => CustomTextWithBackground(description: tag))
                      .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key, required this.jobEntity});

  final AdvertisementJobEntity jobEntity;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Color(0xff1f2021),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blueGrey[900],
          child: CustomText(jobEntity.jobTitle.characters.first),
        ),

        title: CustomText(jobEntity.jobTitle, fontSize: 19),
        subtitle: CustomText(jobEntity.companyName),
        trailing: CustomText(
          "${jobEntity.currency} ${jobEntity.salaryRange}/m",
        ),
      ),
    );
  }
}
