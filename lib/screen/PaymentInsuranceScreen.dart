import 'package:flutter/material.dart';

import 'BookingConfirmedScreen.dart';

class PaymentInsuranceScreen extends StatefulWidget {
  final String price;

  const PaymentInsuranceScreen({super.key, required this.price});

  @override
  State<PaymentInsuranceScreen> createState() => _PaymentInsuranceScreenState();
}

class _PaymentInsuranceScreenState extends State<PaymentInsuranceScreen> {
  bool agreePolicy = false;
  bool understandInstructions = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 16),

            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 6),
                const Text(
                  "Confirm appointment",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade100.withOpacity(0.4),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Instructions",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Arrive 15 minutes before your appointment with your form filled out and ready.",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Price", style: TextStyle(fontSize: 16)),
                Text(
                  "\$${widget.price}",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  "\$${widget.price}",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/visa.png",
                    height: 32,
                    width: 50,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Visa…9876",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Exp. 10/2030",
                            style:
                            TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),

                  const Icon(Icons.more_horiz),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: const [
                Text(
                  "Want to claim on your insurance?",
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(width: 6),
                Icon(Icons.info_outline, size: 18),
              ],
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 26),
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "Select insurance card +",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Payment policy",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "A valid credit card is required to schedule your appointment. We do not accept prepaid cards, gift cards or debit cards.\n\n"
                  "Your credit card will be billed AFTER your appointment is completed, or right after a late cancellation or no-show, and a receipt will be issued by email. "
                  "Unsuccessful credit card payments may be subject to a fee."
                  "Your credit card will be billed AFTER your appointment is completed, or right after a late cancellation or no-show, and a receipt will be issued by email. "
                  "Unsuccessful credit card payments may be subject to a fee.",
              style: TextStyle(fontSize: 14, height: 1.4),
            ),

            const SizedBox(height: 10),
            const Text(
              "Late cancellation policy",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Cancellation within 24 hours of the scheduled appointment will be subject to "
                  "50% cancellation fee. No-shows will be subject to a 100% cancellation fee.",
              style: TextStyle(fontSize: 14, height: 1.4),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Checkbox(
                  value: agreePolicy,
                  onChanged: (v) {
                    setState(() => agreePolicy = v!);
                  },
                ),
                const Expanded(
                  child: Text(
                    "I agree to the Payment and Cancellation policies",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),

            Row(
              children: [
                Checkbox(
                  value: understandInstructions,
                  onChanged: (v) {
                    setState(() => understandInstructions = v!);
                  },
                ),
                const Expanded(
                  child: Text(
                    "I have read and understood the instructions",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        height: 90,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 8),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Service Name goes here", style: TextStyle(fontSize: 14)),
                SizedBox(height: 4),
                Text("60 min",
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),

            ElevatedButton(
              onPressed: (agreePolicy && understandInstructions)
                  ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BookingConfirmedScreen(),
                  ),
                );
              }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: (agreePolicy && understandInstructions)
                    ? Colors.blue
                    : Colors.grey.shade300,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                "Book now \$${widget.price}",
                style: TextStyle(
                  color: (agreePolicy && understandInstructions)
                      ? Colors.white
                      : Colors.grey,
                  fontSize: 16,
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
