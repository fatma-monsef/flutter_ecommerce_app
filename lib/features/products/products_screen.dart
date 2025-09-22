import 'package:flutter/material.dart';
import 'package:untitled/core/responsive/inject_responsive_info.dart';
import 'package:untitled/core/themes/colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:untitled/features/products/components/offers_section.dart';

class ProductsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {"image": 'assets/images/skincare.jpeg', "price": 200},
    {"image": 'assets/images/download (5).jpeg', "price": 250},
    {"image": 'assets/images/download (8).jpeg', "price": 300},
    {"image": 'assets/images/download (9).jpeg', "price": 350},
    {"image": 'assets/images/download (11).jpeg', "price": 400},
    {"image": 'assets/images/Dior.jpeg', "price": 500},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Our Products",
          style: TextStyle(
              color: AppColors.white, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        backgroundColor: AppColors.bink,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30.h),
              Text(
                "Featured Products",
                style: TextStyle(
                    color: AppColors.bink,
                    fontWeight: FontWeight.w800,
                    fontSize: 20),
              ),
              SizedBox(height: 20.h),

             
              CarouselSlider(
                options: CarouselOptions(
                  height: 200.0,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  aspectRatio: 16 / 9,
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enableInfiniteScroll: true,
                  autoPlayAnimationDuration: Duration(seconds: 1),
                  viewportFraction: 0.8,
                ),
                items: products
                    .map((item) => ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            item["image"],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ))
                    .toList(),
              ),

              SizedBox(height: 30.h),
              Text(
                "Shop Our Products",
                style: TextStyle(
                    color: AppColors.bink,
                    fontWeight: FontWeight.w800,
                    fontSize: 20),
              ),

              SizedBox(
                height: 300.h,
                child: GridView.builder(
                 
                  itemCount: products.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 9 / 16,
                  ),
                  itemBuilder: (context, index) {
                    final item = products[index];

                    return ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        children: [
  
                          Positioned.fill(
                            child: Image.asset(
                              item["image"],
                              fit: BoxFit.cover,
                            ),
                          ),

                          
                          Positioned(
                            bottom: 8,
                            left: 8,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "${item["price"]} EGP",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                         
                          Positioned(
                            top: 8,
                            right: 8,
                            child: GestureDetector(
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Added to cart",
                                    ),
                                    duration: Duration(seconds: 2),
                                    backgroundColor: AppColors.bink,
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  shape: BoxShape.circle,
                                ),
                                padding: EdgeInsets.all(6),
                                child: Icon(
                                  Icons.shopping_cart,
                                  color: AppColors.bink,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30.h,),
              OffersSection(),

            ],
          ),
        ),
      ),
    );
  }
}

