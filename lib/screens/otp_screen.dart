import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_today/constants.dart';
import 'package:task_today/screens/login_screen.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.white,
      appBar: AppBar(
        backgroundColor: Constants.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Constants.black),
      ),

      /// VERIFY BUTTON
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Constants.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              "Verify",
              style: TextStyle(
                fontFamily: "Poppins",
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Constants.black,
              ),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const SizedBox(height: 20),

            /// TITLE
            Text(
              "Verify Phone Number",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Constants.black,
              ),
            ),

            const SizedBox(height: 6),

            /// SUBTITLE
            Text(
              "Please enter the 4 digit code sent to +91 8238658810 through SMS",
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),

            const SizedBox(height: 30),

            /// OTP BOXES
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, (index) => _otpBox()),
            ),

            const SizedBox(height: 20),

            /// RESEND TEXT
            Center(
              child: RichText(
                text: TextSpan(
                  text: "Haven’t got the confirmation code yet? ",
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  children: [
                    TextSpan(
                      text: "00:59",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Constants.primary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // Resend OTP
                        },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// OTP SINGLE BOX
  Widget _otpBox() {
    return SizedBox(
      width: 55,
      height: 55,
      child: TextField(
        keyboardType: TextInputType.number,
        maxLength: 1,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
