import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(13.0),
          child: Text(
            'Account Information',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
        ),
      ),
      body: SingleChildScrollView(
        // ✅ Makes content scrollable
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.white,

              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Image.asset('assets/profile.png'),
              ),
            ),

            const SizedBox(height: 38),


            // Reusable profile info
            _buildInfoTile("Name", "Zakaria Rabby"),
            _buildInfoTile("Email", "name@example.com"),
            _buildInfoTile("Phone Number", "0123456789"),
            _buildInfoTile("Country", "Bangladesh"),
            _buildInfoTile("City", "Sylhet"),
            _buildInfoTile("Address", "Chhatak, Sunamgonj, 12/8AB"),
            const SizedBox(height: 32),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.deepPurpleAccent,
              ),
              height: 40,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10),

              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.edit, color: Colors.white,),
                    // icon: SvgPicture.asset('assets/Edit.svg', width: 20, height: 20),
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Edit',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                      color: Colors.white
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

  // 👇 A helper widget for cleaner code
   _buildInfoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
            fontWeight: FontWeight.w400,
          ),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xff1D1E20),
            fontWeight: FontWeight.w500,
          ),
        ),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
