import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {

  final String title;

  const TopBar({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 25),

      color: Colors.white,

      child: Row(
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
            ),
          ),

          const SizedBox(width: 20),

          const CircleAvatar(
            radius: 22,
            child: Icon(Icons.person),
          ),

          const SizedBox(width: 10),

          const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Administrador",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                "Zoonosis Punata",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}