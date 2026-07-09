import 'package:flutter/material.dart';
import 'package:visit_cambodia/model/place.dart';
import 'package:visit_cambodia/view/detailPage.dart';
import 'package:visit_cambodia/view/homePage.dart';

class Explorepage extends StatelessWidget {
  const Explorepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "AllDestinations",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [Icon(Icons.notifications_outlined)],
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [_buildSearchBox(), _buildCategories(), _buildGridView()],
        ),
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: place.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: 3 / 3.6,
        mainAxisSpacing: 2,

        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) {
        final item = place[index];
        return Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 8),
          child: Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Detailpage(item)),
                    );
                  },
                  child: Stack(
                    alignment: Alignment.topRight,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.only(
                          topRight: Radius.circular(8),
                          topLeft: Radius.circular(8),
                        ),
                        child: Image.network(
                          item.image,
                          fit: BoxFit.fitHeight,
                          height: 120,
                          width: double.maxFinite,
                        ),
                      ),
                      Positioned(
                        right: 8,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200.withValues(alpha: .4),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.favorite_border_outlined, size: 16),
                        ),
                      ),
                    ],
                  ),
                ),
                //about
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 2,
                  ),
                  child: Text(
                    maxLines: 1,
                    item.name,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, color: Colors.deepOrange),
                    Text(
                      item.location.toUpperCase(),
                      style: TextStyle(
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                // price + ratig
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6.0,
                      vertical: 0,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Container(
                            width: 55,
                            child: Row(
                              children: [
                                Icon(Icons.star, size: 20, color: Colors.amber),
                                SizedBox(width: 2),
                                Text(
                                  item.rating.toStringAsFixed(2),
                                  style: TextStyle(
                                    color: Colors.deepOrange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          "\$${item.price.toStringAsFixed(2)}",
                          style: TextStyle(
                            color: Colors.deepOrange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategories() {
    return Container(
      padding: EdgeInsets.all(8),
      width: double.infinity,
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              width: 120,
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: Text(
                  item,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBox() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        height: 70,
        // color: Colors.amber,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: const Color.fromARGB(86, 214, 214, 214),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  hintText: "Search temple, island..",
                ),
              ),
            ),
            SizedBox(width: 16),
            Container(
              // color: Colors.blue,
              decoration: BoxDecoration(
                color: Colors.deepOrange.shade400,
                borderRadius: BorderRadius.circular(16),
              ),

              padding: EdgeInsets.all(8),
              width: 50,
              height: 50,
              child: Icon(
                Icons.chrome_reader_mode_rounded,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
