import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/product_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'counter_logic.dart';

class DetailScreen extends StatefulWidget {
  Product item;
  DetailScreen(this.item);
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    int cnt = context.watch<CounterLogic>().counter;
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(
        title: Text("${item.title}"),
        // toolbarHeight: 20,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    double screenWidth = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 8,
      ),
      child: _buildContent(),
    );
  }

  Widget _buildContent() {
    final item = widget.item;

    return Column(
      children: [
        _buildSlideshow(item.images),
        // Padding(
        //   padding: const EdgeInsets.symmetric(horizontal: 8),
        //   child: Card(
        //     // elevation: 10,
        //     child: ListTile(
        //       // leading: FaIcon(FontAwesomeIcons.cartShopping),
        //       // title: Text("${item.title}"),
        //       // iconColor: Colors.red,
        //       // selectedColor: Colors.blue,
        //       // textColor: Colors.green,
        //     ),
        //     // color: Colors.amber,
        //   ),
        // ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(
              leading: FaIcon(FontAwesomeIcons.cartShopping),
              title: Text("${item.title}"),
              // iconColor: Colors.red,
              // selectedColor: Colors.blue,
              // textColor: Colors.green,
            ),
            // color: Colors.amber,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(
              // leading: FaIcon(FontAwesomeIcons.cartShopping),
              title: Text("${item.description}"),
              // iconColor: Colors.red,
              // selectedColor: Colors.blue,
              // textColor: Colors.green,
            ),
            // color: Colors.amber,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(
              leading: FaIcon(FontAwesomeIcons.dollarSign),
              title: Text("USD ${item.price.toStringAsFixed(2)}"),
              // iconColor: Colors.red,
              // selectedColor: Colors.blue,
              // textColor: Colors.green,
            ),
            // color: Colors.amber,
          ),
        ),
      ],
    );
  }

  Widget _buildSlideshow(List<String> images) {
    return CarouselSlider.builder(
      itemCount: images.length,
      options: CarouselOptions(aspectRatio: 4 / 2, viewportFraction: 0.5),
      itemBuilder: (context, index, viewIndex) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: images[index],
              placeholder: (_, _) => Container(color: Colors.grey),
              errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}
