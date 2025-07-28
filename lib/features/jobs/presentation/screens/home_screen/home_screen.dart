import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/configs/configs.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/screens/home_screen/components/error_widget.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/providers/advertisement_provider.dart';
import 'package:top_jobs_flutter/features/shared/helpers/extensions/date_time_extension.dart';
import '../../../../shared/components/components.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    if (mounted) {
      ref.read(advertisementJobProvider.notifier).findAll();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final advertisementJobProviderAsync = ref.watch(advertisementJobProvider);
    return Scaffold(
      appBar: AppBar(title: CustomText("Vagas", fontSize: 25)),
      body: advertisementJobProviderAsync.when(
        data:
            (data) => ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final entity = data[index];
                return GestureDetector(
                  onTap:
                      () => ref
                          .read(appRouterProvider)
                          .push("$homeScreen/$detailsScreen", extra: entity),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Card(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blueGrey[900],
                              child: CustomText(
                                entity.jobTitle.characters.first,
                              ),
                            ),
                            title: CustomText(
                              entity.jobTitle,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                            subtitle: CustomText(entity.companyName),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomTextWithBackground(
                                description: entity.level,
                              ),
                              CustomTextWithBackground(
                                description: entity.location,
                              ),
                              CustomTextWithBackground(
                                description:
                                    "${entity.currency} ${entity.salaryRange.toStringAsFixed(2)}/m",
                              ),
                            ],
                          ),

                          ListTile(
                            leading: Icon(
                              Icons.access_time,
                              color: Colors.white,
                            ),
                            title: CustomText(DateTime.now().format()),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
        error: (error, stackTrace) => CustomErrorWidget(error: "$error"),
        loading: () => CircularProgressIndicator.adaptive(),
      ),
    );
  }
}
