import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/features/shared/components/components.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText("Profile", fontWeight: FontWeight.bold, fontSize: 32),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 10,
            children: [
              ProfileInformation(
                title: "CV guardado",
                subtitle: "Nenhum cv carregado",
                icon: Icon(Icons.clear_sharp, color: Colors.grey),
                onTap: () {},
              ),

              ProfileInformation(
                title: "Memorizar",
                subtitle: "Usar cv nas proximas candidatoras",
                icon: Switch.adaptive(value: true, onChanged: (value) {}),
                onTap: () {},
              ),
              ProfileInformation(
                title: "Tema",
                subtitle: "Modo escuro",
                icon: Switch.adaptive(value: true, onChanged: (value) {}),
                onTap: () {},
              ),

              const Spacer(),
              FilledButton.icon(
                onPressed: () => {},
                label: const Text("Logout"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileInformation extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? icon;
  final void Function()? onTap;

  const ProfileInformation({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: Colors.white,
      child: ListTile(
        title: CustomText(title, color: Colors.grey),
        subtitle: CustomText(subtitle ?? "", color: Colors.grey),
        trailing:
            icon ?? Icon(Icons.arrow_forward_ios_sharp, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
