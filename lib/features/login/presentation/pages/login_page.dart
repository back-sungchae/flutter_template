import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/ui/layouts/common_layout.dart';
import '../../../../core/ui/theme/app_tokens.dart';
import '../../../../core/ui/widgets/section/section_box.dart';
import '../provider/login_provider.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginProvider);
    final notifier = ref.read(loginProvider.notifier);

    final emailController = TextEditingController();
    final pwController = TextEditingController();

    return CommonLayout(
      appBarTitle: const Text('Login'),
      sections: [
        SectionBox(
          title: 'Sign in',
          actionText: 'Help',
          onActionTap: () {},
          child: Column(
            children: [
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: pwController,
                decoration: const InputDecoration(labelText: "Password"),
                obscureText: true,
              ),
              const SizedBox(height: AppTokens.spacingLg2),
              state.isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    notifier.login(
                      emailController.text.trim(),
                      pwController.text.trim(),
                    );
                  },
                  child: const Text("Login"),
                ),
              ),
              if (state.error != null) ...[
                const SizedBox(height: AppTokens.spacingSm2),
                Text(
                  state.error!,
                  style: const TextStyle(color: Colors.red),
                ),
              ]
            ],
          ),
        ),
      ],
    );
  }
}
