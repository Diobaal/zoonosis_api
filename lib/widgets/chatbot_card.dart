import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ChatbotCard extends StatelessWidget {
  const ChatbotCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Icon(
            Icons.smart_toy,
            size: 90,
            color: AppColors.primaryBlue,
          ),

          const SizedBox(height: 15),

          const Text(
            "Zooni 🤖",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "¿En qué puedo ayudarte hoy?",
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {},
            child: const Text("Abrir Chat"),
          )
        ],
      ),
    );
  }
}