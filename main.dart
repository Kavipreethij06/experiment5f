import 'package:flutter/material.dart';

void main() {
  runApp(const BarcodeNavigationApp());
}

class BarcodeNavigationApp extends StatelessWidget {
  const BarcodeNavigationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation and Routing',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const NavigationAndRoutingScreen(),
        '/scan': (context) => const ScanScreen(),
      },
    );
  }
}

class NavigationAndRoutingScreen extends StatelessWidget {
  const NavigationAndRoutingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Match image background + AppBar style
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E88E5), // blue bar like image
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // If there's a previous route, go back. Otherwise do nothing.
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Navigation and Routing',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Big barcode icon inside a light container
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.qr_code_2,
                      size: 96,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                // Title text (big, bold)
                const Text(
                  'BARCODE\nSCANNER',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    height: 1.05,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 28),
                // Scan button (blue)
                SizedBox(
                  width: 200,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/scan');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E88E5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 3,
                    ),
                    child: const Text(
                      'Scan Barcode',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A simple placeholder "scanner" screen to demonstrate navigation.
/// Replace contents with actual camera/scanner implementation (e.g., mobile_scanner) if needed.
class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E88E5),
        title: const Text('Barcode Scanner'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Camera placeholder area (rounded frame like scanning view)
            Expanded(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.blueAccent.withOpacity(0.9), width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  width: double.infinity,
                  height: 360,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.qr_code_scanner, size: 72, color: Colors.blueAccent),
                      SizedBox(height: 12),
                      Text(
                        'Align the barcode within the frame to scan',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Action buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 18),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Simulate finishing scan and return a fake scanned value
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (c) => const ScanResultScreen(scannedValue: '0123456789012'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.camera),
                      label: const Text('Start Scan'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E88E5),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Scan result mock screen (shows scanned data). In a real app pass real data.
class ScanResultScreen extends StatelessWidget {
  final String scannedValue;
  const ScanResultScreen({super.key, required this.scannedValue});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E88E5),
        title: const Text('Scan Result'),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.verified, size: 84, color: Colors.green),
                const SizedBox(height: 18),
                const Text(
                  'Scanned Barcode Data:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                Text(
                  scannedValue,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E88E5),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 160,
                  child: ElevatedButton(
                    onPressed: () {
                      // Go back to home (NavigationAndRoutingScreen)
                      Navigator.popUntil(context, ModalRoute.withName('/'));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
