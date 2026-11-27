import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:permission_handler/permission_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const CashierApp());
}

class CashierApp extends StatelessWidget {
  const CashierApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'BENHAMID',
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff1f9d76)), useMaterial3: true),
    home: const CashierHome(),
  );
}

class CashierHome extends StatefulWidget {
  const CashierHome({super.key});
  @override
  State<CashierHome> createState() => _CashierHomeState();
}

class _CashierHomeState extends State<CashierHome> {
  InAppWebViewController? controller;
  double progress = 0;
  bool loadError = false;

  Future<PermissionResponse> handleWebPermission(InAppWebViewController c, PermissionRequest request) async {
    if (request.resources.contains(PermissionResourceType.CAMERA)) {
      final status = await Permission.camera.request();
      return PermissionResponse(resources: request.resources,
        action: status.isGranted ? PermissionResponseAction.GRANT : PermissionResponseAction.DENY);
    }
    return PermissionResponse(resources: request.resources, action: PermissionResponseAction.DENY);
  }

  Future<bool> handleBack() async {
    if (controller != null && await controller!.canGoBack()) {
      await controller!.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, result) async {
      if (!didPop && await handleBack() && mounted) SystemNavigator.pop();
    },
    child: Scaffold(
      body: SafeArea(child: Stack(children: [
        InAppWebView(
          initialFile: 'assets/cashier.html',
          initialSettings: InAppWebViewSettings(
            javaScriptEnabled: true,
            domStorageEnabled: true,
            databaseEnabled: true,
            supportZoom: true,
            builtInZoomControls: false,
            allowFileAccess: true,
            allowContentAccess: true,
            thirdPartyCookiesEnabled: true,
            mediaPlaybackRequiresUserGesture: false,
            allowsInlineMediaPlayback: true,
            useShouldOverrideUrlLoading: true,
            isInspectable: false,
          ),
          onWebViewCreated: (c) => controller = c,
          onProgressChanged: (c, value) { if (mounted) setState(() => progress = value / 100); },
          onPermissionRequest: handleWebPermission,
          onLoadStop: (c, url) { if (mounted) setState(() => loadError = false); },
          onReceivedError: (c, request, error) {
            if (request.isForMainFrame == true && mounted) setState(() => loadError = true);
          },
        ),
        if (progress < 1) Align(alignment: Alignment.topCenter, child: LinearProgressIndicator(value: progress)),
        if (loadError) Center(child: Card(child: Padding(
          padding: const EdgeInsets.all(18), child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('تعذّر تحميل صفحة الكاشير'), const SizedBox(height: 8),
            FilledButton(onPressed: () { setState(() => loadError = false); controller?.reload(); }, child: const Text('إعادة المحاولة')),
          ]),
        ))),
      ])),
    ),
  );
}