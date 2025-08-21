
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:top_jobs_flutter/configs/configs.dart';
import 'features/auth/presentation/ui/helpers/helpers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(ProviderScope(child: const MyApp()));

  await Environment.initEnvironment();

}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'te.',
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(true),
      routerConfig: appRouter,
      scaffoldMessengerKey: MessagesService.messengerKey,
    );
  }
}
