import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../reusable/app_bar/app_bar.dart';
import '../controllers/aboutus_controller.dart';

class AboutusView extends GetView<AboutusController> {
  const AboutusView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LopawsAppBar(
        appBarType: BarType.normal,
        leadingWidget: SizedBox.shrink(),
        centerTitle: true,
        titleText: "About Us",
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Text(
            """
Mylopaws has a vision of “Creating strong & tightly bonded Paw families across the globe”. We strongly believe that having a pawfriend in one’s life brings a new colour of happiness which is consistent & unabashed.
Mylopaws is pleased to introduce a curated & intelligent Marketplace as well as a free of cost Adoptions platform!

Mylopaws Marketplace:
Launching a one-stop global intelligent marketplace to serve & provide terrific experiences for a pet parent. We are launching key categories across products & services for a pet parent like you to browse & buy anything & everything at a single click of a button. Our key categories being launched include:

1. Travel: Now, book smooth & comfortable cab rides for you & your pet to travel anywhere. Book a beachy vacation, schedule a trip for vaccination or just enjoy a good roam with your pet - click, schedule & enjoy a ride with Mylopaws now!
2. Food: Discover unique & quality assured food products at our marketplace to make your pet's diet wholesome & delicious. Like us, our paws want to explore various flavours and dishes and you can find them all at our Marketplace. Browse now!
3. Experiences: Be it grooming, vet visit, boarding, insuring your pet’s health or a cool resort stay - Mylopaws will bring smooth & quality assured experiences for you to create a strong and tighter bond with your pawchild. Book with Mylopaws now!
4. Toys: Mind stimulation is as important for a paw as it is for us. Hence, we bring diverse & curated toys for your pawchild to bring his/her creativity out. Start playing now!

Mylopaws Adoptions:
But... wait! Are you looking to adopt a pawchild?
If you don't have a pawchild and are looking to imbue your life with the love & care of a pawchild, check out our Adoptions platform where you can meet your pawchild & start the adoption process with a single swipe! Register yourself as an adopter & start your pawfam journey with a guided experience from Mylopaws.

Download India’s most loved pet care app and enhance your paw child caring experience with content, community, and curated products & services. Or start your paw family with us today!
If you have any questions or issues related to Mylopaws, reach out to us at customercare@mylopaws.com or call us at +91-9036608453.
            """,
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
