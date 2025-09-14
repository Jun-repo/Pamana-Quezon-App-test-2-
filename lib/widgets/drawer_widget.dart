import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      ),
      child: Drawer(
        width: 250,
        elevation: 8.0,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(
                color: Colors.black,
                border: Border.all(color: Colors.white, width: 0),
                image: DecorationImage(
                  image: const AssetImage('assets/images/texture_1.jpg'),
                  fit: BoxFit.cover,
                  opacity: 0.7,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.grey[300],
                    radius: 30,
                    backgroundImage: AssetImage('assets/icons/people.png'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'John Doe',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  Text(
                    'Software Engineer',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/scanner.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Scanner'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(
              thickness: 0.1,
              color: Colors.grey[600],
              indent: 12.0,
              endIndent: 12.0,
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/file_transfer.png',
                width: 24,
                height: 24,
              ),
              title: const Text('File Transfer'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/cloud_upload.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Upload Cloud'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: Image.asset(
                'assets/icons/recycle_bin.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Recycle Bin'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(
              thickness: 0.1,
              color: Colors.grey[600],
              indent: 12.0,
              endIndent: 12.0,
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/barcode.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Create Scan Code'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/create_forms.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Create Forms'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(
              thickness: 0.1,
              color: Colors.grey[600],
              indent: 12.0,
              endIndent: 12.0,
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/feedback.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Feedback'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/costumer_service.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Costumer Service'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(
              thickness: 0.1,
              color: Colors.grey[600],
              indent: 12.0,
              endIndent: 12.0,
            ),
            ListTile(
              leading: Image.asset(
                'assets/icons/settings.png',
                width: 24,
                height: 24,
              ),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
