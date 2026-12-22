part of '../../main.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.register});
  final bool register;
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool obscure = true, remember = true;
  final form = GlobalKey<FormState>();
  final name = TextEditingController(),
      email = TextEditingController(),
      password = TextEditingController(),
      confirmPassword = TextEditingController(),
      phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final reg = widget.register;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(26),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Form(
                key: form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: Get.back,
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      reg ? 'Create your account' : 'Welcome back 👋',
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        color: ink,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      reg
                          ? 'Join us for your next great meal.'
                          : 'Your next delicious meal is just a tap away.',
                      style: const TextStyle(color: muted),
                    ),
                    const SizedBox(height: 28),
                    if (reg) _field('Full name', name, Icons.person_outline),
                    _field(
                      'Email address',
                      email,
                      Icons.mail_outline,
                      type: TextInputType.emailAddress,
                    ),
                    if (reg)
                      _field(
                        'Phone number',
                        phone,
                        Icons.phone_outlined,
                        type: TextInputType.phone,
                      ),
                    TextFormField(
                      controller: password,
                      obscureText: obscure,
                      validator: (v) => (v == null || v.length < 6)
                          ? 'Use at least 6 characters'
                          : null,
                      decoration: _dec('Password', Icons.lock_outline).copyWith(
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => obscure = !obscure),
                          icon: Icon(
                            obscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                        ),
                      ),
                    ),
                    if (reg)
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: TextFormField(
                          controller: confirmPassword,
                          obscureText: obscure,
                          validator: (v) => v != password.text
                              ? 'Passwords do not match'
                              : null,
                          decoration: _dec(
                            'Confirm password',
                            Icons.lock_outline,
                          ),
                        ),
                      ),
                    if (!reg)
                      Row(
                        children: [
                          Checkbox(
                            value: remember,
                            activeColor: pink,
                            onChanged: (v) =>
                                setState(() => remember = v ?? false),
                          ),
                          const Text('Remember me'),
                          const Spacer(),
                          TextButton(
                            onPressed: () => Get.snackbar(
                              'Reset password',
                              'Password reset is available when connected to an account.',
                            ),
                            child: const Text('Forgot password?'),
                          ),
                        ],
                      ),
                    const SizedBox(height: 20),
                    _primary(reg ? 'Create account' : 'Log in', () {
                      if (form.currentState!.validate()) {
                        Get.offAllNamed('/home');
                      }
                    }),
                    const SizedBox(height: 15),
                    Center(
                      child: TextButton(
                        onPressed: () => Get.snackbar(
                          'Google sign in',
                          'Connect an authentication provider to enable Google sign in.',
                        ),
                        child: const Text(
                          'Continue with Google',
                          style: TextStyle(
                            color: ink,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () =>
                            Get.offNamed(reg ? '/login' : '/register'),
                        child: Text(
                          reg
                              ? 'Already have an account? Log in'
                              : 'New here? Create an account',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController ctrl,
    IconData icon, {
    TextInputType? type,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: TextFormField(
      controller: ctrl,
      keyboardType: type,
      validator: (v) =>
          (v == null || v.trim().isEmpty) ? 'Please enter your $label' : null,
      decoration: _dec(label, icon),
    ),
  );
}
