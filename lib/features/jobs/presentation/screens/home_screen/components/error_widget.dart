import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:top_jobs_flutter/features/shared/components/custom_text.dart';
import 'package:top_jobs_flutter/features/shared/helpers/helpers.dart';

import '../../../providers/advertisement_provider.dart'
    show advertisementJobProvider;

class CustomErrorWidget extends ConsumerWidget {
  const CustomErrorWidget({super.key, this.error});
  final dynamic error;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText("🥲", fontSize: 50),
            CustomText("$error Algo errado aconteceu!"),
            15.height,
            FilledButton(
              onPressed: () {
                ref.read(advertisementJobProvider.notifier).findAll();
              },
              child: CustomText("Tentar novamente"),
            ),
          ],
        ),
      ),
    );
  }
}
