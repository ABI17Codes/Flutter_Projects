import 'package:ecommerce/views/cart_screen.dart';
import 'package:ecommerce/wigets/productlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  int currentpage = 0;

  late stt.SpeechToText? _speech;
  bool _isListening = false;
  String _lastWords = '';
  bool _speechEnabled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeSpeech();
    });
  }

  void _initializeSpeech() async {
    _speech = stt.SpeechToText();
    _speechEnabled = await _speech!.initialize(
      onStatus: (status) {
        print('Speech status: $status');
        if (status == stt.SpeechToText.doneStatus || status == 'notListening') {
          setState(() {
            _isListening = false;
          });
        }
      },
      onError: (errorNotification) {
        print('Speech error: $errorNotification');
        setState(() {
          _isListening = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${errorNotification.errorMsg}'),
            backgroundColor: Colors.red,
          ),
        );
      },
    );
    setState(() {});
  }

  Future<bool> _checkMicrophonePermission() async {
    var status = await Permission.microphone.status;

    if (status.isDenied) {
      status = await Permission.microphone.request();

      if (status.isDenied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Microphone permission is required for voice search'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }
    }

    if (status.isPermanentlyDenied) {
      _showPermissionSettingsDialog();
      return false;
    }

    return status.isGranted;
  }

  void _showPermissionSettingsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Permission Required'),
          content: const Text(
            'Microphone permission is permanently denied. '
            'Please enable it in app settings to use voice search.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
              child: const Text('Open Settings'),
            ),
          ],
        );
      },
    );
  }

  void _startListening() async {
    bool hasPermission = await _checkMicrophonePermission();
    if (!hasPermission) {
      return;
    }

    if (!_speechEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Speech recognition is not available on this device'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isListening = true);

    _speech!.listen(
      onResult: (result) {
        setState(() {
          _lastWords = result.recognizedWords;
          searchController.text = _lastWords;
        });

        if (result.finalResult) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Recognized: $_lastWords'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
      listenFor: const Duration(seconds: 30),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
      localeId: "en_US",
      onSoundLevelChange: (level) {
        // Optional: You can use this for visual feedback like sound waves
        print('Sound level: $level');
      },
    );
  }

  void _stopListening() {
    if (_isListening && _speech != null) {
      _speech!.stop();
      setState(() => _isListening = false);
    }
  }

  void _toggleListening() async {
    if (_isListening) {
      _stopListening();
    } else {
      _startListening();
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return SafeArea(
      minimum: const EdgeInsets.only(right: 20, left: 20, top: 20),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Image.asset(
            "assets/images/logo2.jpg",
            width: screenWidth * 0.3,
            height: screenHeight * 0.05,
          ),
          centerTitle: true,
          surfaceTintColor: Colors.white,
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
              icon: Icon(Icons.shopping_cart_outlined),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: _isListening
                      ? "Listening..."
                      : "Search any product",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  suffixIcon: GestureDetector(
                    onTap: _toggleListening,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        _isListening ? Icons.mic : Icons.mic_none,
                        color: _isListening ? Colors.red : Colors.grey,
                        size: 24,
                      ),
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: _isListening
                      ? Colors.red.withOpacity(0.1)
                      : Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                ),
              ),

              if (_isListening)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.record_voice_over,
                        color: Colors.red,
                        size: 16,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Listening... Speak now",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 8),
                      // Pulsing animation
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "52,348+ Items",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  Row(
                    children: [
                      _smallButton(Icons.swap_vert, "Sort"),
                      const SizedBox(width: 8),
                      _smallButton(Icons.filter_alt_outlined, "Filter"),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),
              // Text("data"),
              // Text(
              //   "Debug: products.length = ${products.length}",
              //   style: TextStyle(
              //     color: Colors.red,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),

              // GridView.builder(
              //   shrinkWrap: true,
              //   physics: const NeverScrollableScrollPhysics(),
              //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              //     crossAxisCount: 2,
              //     childAspectRatio: 0.7, // Crucial for proper sizing
              //     crossAxisSpacing: 10,
              //     mainAxisSpacing: 10,
              //   ),
              //   itemCount: products.length,
              //   itemBuilder: (context, index) {
              //     final Product product = products[index];
              //     return Card(
              //       elevation: 2,
              //       child: Container(
              //         padding: const EdgeInsets.all(8),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             // Placeholder for product image
              //             Container(
              //               width: double.infinity,
              //               height: 120,
              //               color: Colors.grey[200],
              //               child: const Icon(Icons.image, color: Colors.grey),
              //             ),
              //             const SizedBox(height: 8),
              //             Text(
              //               product.title,
              //               style: const TextStyle(
              //                 fontWeight: FontWeight.bold,
              //                 fontSize: 14,
              //               ),
              //               maxLines: 2,
              //               overflow: TextOverflow.ellipsis,
              //             ),
              //           ],
              //         ),
              //       ),
              //     );
              //   },
              // ),
              ProductlistScreen(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _smallButton(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [Text(label), const SizedBox(width: 4), Icon(icon, size: 18)],
      ),
    );
  }

  @override
  void dispose() {
    _speech!.stop();
    super.dispose();
  }
}
