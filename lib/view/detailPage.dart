import 'package:flutter/material.dart';
import 'package:visit_cambodia/model/place.dart';

class Detailpage extends StatelessWidget {
  //  Detailpage({super.key});
  Place item;
  Detailpage(this.item);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Icon(Icons.bookmark_border_outlined, color: Colors.deepOrange),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 8),
        centerTitle: true,
        title: Text(
          "Visit Cambodia",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            // color: Colors.green.shade800,
          ),
        ),
      ),
      body: Container(
        width: 900,
        height: double.maxFinite,
        // color: Colors.red,
        child: Stack(
          children: [
            InkWell(
              onTap: () {},
              child: Image.network(item.image, fit: BoxFit.cover, height: 350),
            ),
            Positioned(
              top: 280,
              left: 0,
              right: 0,
              child: Container(
                height: 470,
                width: 420,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
                        child: Text(
                          item.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                          ),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: Colors.deepOrange,
                          ),
                          Text(
                            item.location.toUpperCase(),
                            style: TextStyle(
                              color: Colors.deepOrange,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 16),
                      Text(
                        'About',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(item.description),
                      SizedBox(height: 28),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Entrance Fee"),
                                Text(
                                  "\$${item.price.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepOrange,
                                  ),
                                ),
                              ],
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                foregroundColor: Colors.white,
                                elevation: 5,
                                padding: EdgeInsets.symmetric(horizontal: 24),
                                minimumSize: Size(150, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              onPressed: () {},
                              child: Text("Explore Now"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
