import 'package:flutter/material.dart';
import 'package:portfolio/view/contact/widgets/AddressTextWithIcon.dart';
import 'package:portfolio/view/contact/widgets/contact_form.dart';

class ContactOnTab extends StatelessWidget {
  const ContactOnTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        AddressWithIconCardView(
          icon: Icons.phone,
          title: "Phone",
          dis: "+91 9060043860",
        ),
        SizedBox(height: 20),
        AddressWithIconCardView(
          icon: Icons.email,
          title: "Email",
          dis: "ankitk31r@gmail.com",
        ),
        SizedBox(height: 20),
        AddressWithIconCardView(
          icon: Icons.location_on,
          title: "Address",
          dis: "Aurangabad Bihar 824101",
        ),
        SizedBox(height: 20),
        AddressWithIconCardView(
          icon: Icons.chat,
          title: "Whatsapp",
          dis: "+91 9060043860",
        ),
        SizedBox(height: 30),
        ContactForm()
      ],
    );
  }
}
