import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../theme/app_theme.dart';
import '../widgets/app_background.dart';
import '../widgets/primary_button.dart';
import '../widgets/tick_ring.dart';

class LookAtCameraScreen extends StatefulWidget {
  const LookAtCameraScreen({super.key});

  static const route = '/look';

  @override
  State<LookAtCameraScreen> createState() => _LookAtCameraScreenState();
}

class _LookAtCameraScreenState extends State<LookAtCameraScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  Future<void>? _initializeFuture;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;

    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      controller.dispose();
      _controller = null;
      _initializeFuture = null;
      if (mounted) setState(() {});
      return;
    }

    if (state == AppLifecycleState.resumed) {
      _initializeCamera();
    }
  }

  Future<void> _initializeCamera() async {
    setState(() {
      _error = null;
    });

    final permission = await Permission.camera.request();
    if (!permission.isGranted) {
      setState(() {
        _error = 'Camera permission is required.';
      });
      return;
    }

    try {
      final cameras = await availableCameras();
      final front = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      final controller = CameraController(
        front,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.yuv420,
      );

      _controller = controller;
      _initializeFuture = controller.initialize();
      setState(() {});

      await _initializeFuture;
      if (!mounted) return;
      setState(() {});
    } on CameraException catch (e) {
      setState(() {
        _error = e.description ?? e.code;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final horizontal = (size.width * 0.08).clamp(18, 40).toDouble();

    return AppBackground(
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontal),
            child: Column(
              children: [
                const Spacer(flex: 3),
                _FaceCard(
                  maxWidth: (size.width * 0.9).clamp(280, 420).toDouble(),
                  ringSize: (size.width * 0.6).clamp(240, 320).toDouble(),
                  controller: _controller,
                  initializeFuture: _initializeFuture,
                  error: _error,
                  onRequestPermission: _initializeCamera,
                ),
                const SizedBox(height: 22),
                const Text(
                  'Look at the camera',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const Spacer(flex: 10),
                PrimaryButton(
                  label: 'Start over',
                  backgroundColor: const Color(0xFF2A313C),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                const SizedBox(height: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FaceCard extends StatelessWidget {
  const _FaceCard({
    required this.maxWidth,
    required this.ringSize,
    required this.controller,
    required this.initializeFuture,
    required this.error,
    required this.onRequestPermission,
  });

  final double maxWidth;
  final double ringSize;
  final CameraController? controller;
  final Future<void>? initializeFuture;
  final String? error;
  final VoidCallback onRequestPermission;

  @override
  Widget build(BuildContext context) {
    final previewDiameter = ringSize * 0.72;

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xFF0B0F14).withOpacity(0.55),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFF2B313C), width: 2),
        ),
        child: Center(
          child: TickRing(
            size: ringSize,
            tickCount: 72,
            tickWidth: 4,
            tickLength: 14,
            gap: 10,
            tickColor: const Color(0xFFBFC6CF),
            child: _CameraCircle(
              diameter: previewDiameter,
              controller: controller,
              initializeFuture: initializeFuture,
              error: error,
              onRetry: onRequestPermission,
            ),
          ),
        ),
      ),
    );
  }
}

class _CameraCircle extends StatelessWidget {
  const _CameraCircle({
    required this.diameter,
    required this.controller,
    required this.initializeFuture,
    required this.error,
    required this.onRetry,
  });

  final double diameter;
  final CameraController? controller;
  final Future<void>? initializeFuture;
  final String? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      return ClipOval(
        child: Container(
          width: diameter,
          height: diameter,
          color: const Color(0xFF151B25),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.camera_alt_rounded,
                  color: Color(0x88FFFFFF), size: 36),
              const SizedBox(height: 10),
              Text(
                error!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFBFC6CF),
                  fontSize: 14,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () async {
                  final status = await Permission.camera.status;
                  if (status.isPermanentlyDenied) {
                    await openAppSettings();
                    return;
                  }
                  onRetry();
                },
                child: const Text('Enable camera'),
              ),
            ],
          ),
        ),
      );
    }

    final c = controller;
    final init = initializeFuture;
    if (c == null || init == null) {
      return _PlaceholderCircle(diameter: diameter);
    }

    return ClipOval(
      child: SizedBox(
        width: diameter,
        height: diameter,
        child: FutureBuilder<void>(
          future: init,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done ||
                !c.value.isInitialized) {
              return _PlaceholderCircle(diameter: diameter);
            }

            // CameraPreview preserves aspect ratio, which can letterbox inside a
            // square. Scale it up so it *covers* the circle, then clip.
            final aspect = c.value.aspectRatio;
            if (aspect <= 0) return _PlaceholderCircle(diameter: diameter);
            final scale = aspect >= 1 ? aspect : (1 / aspect);

            return ColoredBox(
              color: Colors.black,
              child: Center(
                child: Transform.scale(
                  scale: scale,
                  child: SizedBox(
                    width: diameter,
                    height: diameter,
                    child: CameraPreview(c),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PlaceholderCircle extends StatelessWidget {
  const _PlaceholderCircle({required this.diameter});
  final double diameter;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2B3646), Color(0xFF151B25)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: SizedBox(
          width: 34,
          height: 34,
          child: CircularProgressIndicator(strokeWidth: 3),
        ),
      ),
    );
  }
}
