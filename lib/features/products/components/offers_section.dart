import 'package:flutter/material.dart';
import 'package:untitled/core/themes/colors.dart';

class OffersSection extends StatelessWidget {
  OffersSection({super.key});

final List<Map<String, String>> offers = [
  {
    "title": "30% Off Accessories",
    "subtitle": "Discount on all fashion accessories",
    "label": "30% OFF",
  },
  {
    "title": "Free Shipping",
    "subtitle": "No delivery charges on accessory orders above \$50",
    "label": "FREE SHIP",
  },
  {
    "title": "Buy 1 Get 1 Free",
    "subtitle": "On selected accessories and jewelry",
    "label": "B1G1",
  },
  {
    "title": "Student Offer",
    "subtitle": "Extra 15% off on accessories with student ID",
    "label": "15% OFF",
  },
];


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
       
            Center(
              child: Text(
                "Hot Offers ",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.bink,
                ),
              ),
            ),
           
         
        SizedBox(height: 10),

       
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: offers.length,
          itemBuilder: (context, index) {
            final offer = offers[index];
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            offer["title"]!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            offer["subtitle"]!,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                          colors: [Colors.purple, AppColors.bink],
                        ),
                      ),
                      child: Text(
                        offer["label"]!,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
