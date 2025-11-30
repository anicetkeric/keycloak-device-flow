import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../core/locator_service.dart';
import '../core/router/route_constants.dart';
import '../cubit/auth/auth_cubit.dart';
import '../cubit/auth/auth_state.dart';
import '../cubit/device_code/device_code_cubit.dart';


import '../cubit/device_code/device_code_state.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  late final DeviceCodeCubit deviceCodeCubit;

  @override
  void initState() {
    super.initState();
    deviceCodeCubit = locator.get<DeviceCodeCubit>();
    deviceCodeCubit.requestDeviceCode();
  }

  @override
  void dispose() {
    deviceCodeCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: deviceCodeCubit),
        BlocProvider(create: (_) => locator.get<AuthCubit>()),
      ],
      child: Scaffold(
        body: MultiBlocListener(
          listeners: [
            /// When DeviceCode is loaded, start polling token
            BlocListener<DeviceCodeCubit, DeviceCodeState>(
              listener: (context, state) {
                if (state is DeviceCodeLoaded) {
                  final deviceCodeResponse = state.response;
                  final deviceCode = deviceCodeResponse.deviceCode;
                  context.read<AuthCubit>().startTokenPolling(deviceCode);
                }
              },
            ),

            /// When AuthCubit gets a token, navigate
            BlocListener<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is AuthLoaded) {
                  // when token received → navigate
                  Navigator.pushReplacementNamed(context, RouteConstants.home);
                }

                if (state is AuthError) {
                  /*ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Auth Error: ${state.errorResponse}")),
                  );*/
                  debugPrint("Auth Error: ${state.errorResponse}");
                }
              },
            ),
          ],
          child: BlocBuilder<DeviceCodeCubit, DeviceCodeState>(
            builder: (context, state) {
              if (state is DeviceCodeLoading || state is DeviceCodeInitial) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: Colors.blueGrey),
                      SizedBox(height: 20),
                      Text("Loading ...", style: TextStyle(color: Colors
                          .white)),
                    ],
                  ),
                );
              }

              if (state is DeviceCodeError) {
                return Center(
                  child: ElevatedButton(
                    onPressed: () =>
                        context.read<DeviceCodeCubit>().requestDeviceCode(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF9500),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 15,
                      ),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text(
                      'Reload',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                );
              }

              return _buildLoadedUI(state as DeviceCodeLoaded);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoadedUI(DeviceCodeLoaded state) {
    // Now state.response is already a DeviceCodeResponse object
    final deviceCodeResponse = state.response;
    final userCode = deviceCodeResponse.userCode;
    final url = deviceCodeResponse.verificationUri;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title
            const Center(
              child: Text(
                'Log in',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -1,
                ),
              ),
            ),
            const Spacer(flex: 2),

            // Main Content Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // LEFT SIDE - QR CODE
                Expanded(
                  flex: 5,
                  child: Column(
                    children: [
                      const Text(
                        'Scan QR code',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'To log in, scan the QR code below with your\nphone camera or a QR reader app',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 48),

                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: QrImageView(
                          data: '$url?code=$userCode',
                          version: QrVersions.auto,
                          size: 220.0,
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // MIDDLE - OR + VERTICAL LINE
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Vertical Divider Line
                        Container(
                          width: 2,
                          height: 260,
                          color: Colors.white24,
                        ),

                        // OR Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            // background to hide line behind text
                            border: Border.all(
                              color: Colors.white24,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Text(
                            'OR',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // RIGHT SIDE - WEBSITE LOGIN
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'To activate this smart TV',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 36),
                        const Text(
                          '1. On your phone or computer, go to:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          url,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 36),
                        const Text(
                          '2. Log in to your account',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 36),
                        const Text(
                          '3. Enter the following code:',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 16),

                        Text(
                          userCode,
                          style: TextStyle(
                            color: Color(0xFFFF9500),
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(flex: 2),

            // FOOTER TEXT WITH LOADING INDICATOR
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'The page may take a few seconds to update after you have completed the steps on your device.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white38,
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white38,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

}
