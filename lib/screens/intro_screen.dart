import 'package:ecom/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  double _dragPosition = 0;
  // This is the total distance the circle can travel
  double _maxDrag = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image
          SizedBox.expand(
            child: CachedNetworkImage(
              imageUrl:
                  "https://images.unsplash.com/photo-1589465885857-44edb59bbff2?q=80&w=687&auto=format&fit=crop",
              fit: BoxFit.cover,
            ),
          ),

          // 2. Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 30.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(flex: 8),
                  Text(
                    "Your Everyday",
                    style: GoogleFonts.poppins(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 2,
                    ),
                    color: Colors.black,
                    child: Text(
                      "Shopping",
                      style: GoogleFonts.poppins(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Text(
                    "Companion!",
                    style: GoogleFonts.poppins(
                      fontSize: 42,
                      fontWeight: FontWeight.w300,
                      height: 1.1,
                    ),
                  ),
                  const Spacer(flex: 1),

                  // 3. Animated Swipe Button
                  LayoutBuilder(
                    builder: (context, constraints) {
                      // Calculate the max drag distance based on the screen width
                      _maxDrag =
                          constraints.maxWidth -
                          65; // Button width - circle width

                      return Container(
                        height: 65,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFF121212),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            // Center Text (Fades out as you swipe)
                            Center(
                              child: Opacity(
                                opacity: (1 - (_dragPosition / _maxDrag)).clamp(
                                  0.0,
                                  1.0,
                                ),
                                child: const Text(
                                  "Get Started",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ),

                            // The Triple Arrows on the right side
                            Positioned(
                              right: 20,
                              child: Opacity(
                                // Arrows disappear as the circle reaches them
                                opacity: (1 - (_dragPosition / _maxDrag)).clamp(
                                  0.2,
                                  0.5,
                                ),
                                child: Row(
                                  children: const [
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // The Sliding Circle Icon
                            Positioned(
                              left: 8 + _dragPosition,
                              child: GestureDetector(
                                onHorizontalDragUpdate: (details) {
                                  setState(() {
                                    _dragPosition += details.delta.dx;
                                    // Constraints
                                    if (_dragPosition < 0) _dragPosition = 0;
                                    if (_dragPosition > _maxDrag)
                                      _dragPosition = _maxDrag;
                                  });
                                },
                                onHorizontalDragEnd: (details) {
                                  if (_dragPosition >= _maxDrag * 0.8) {
                                    // Success! Snap to end and navigate
                                    setState(() => _dragPosition = _maxDrag);
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const HomeScreen(),
                                      ),
                                    ).then(
                                      (value) =>
                                          setState(() => _dragPosition = 0),
                                    );
                                  } else {
                                    // Fail: Snap back to start
                                    setState(() => _dragPosition = 0);
                                  }
                                },
                                child: const CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 25,
                                  child: Icon(
                                    Icons.grid_view_rounded,
                                    color: Colors.black,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
