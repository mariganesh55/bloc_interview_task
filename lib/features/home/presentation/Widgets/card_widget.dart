import 'package:cached_network_image/cached_network_image.dart';
import 'package:decimal_task/features/home/data/cart_model.dart';
import 'package:flutter/material.dart';

class CardWidget extends StatefulWidget {
  CardWidget(this.model, {super.key});

  CartModel? model;

  @override
  State<CardWidget> createState() => _CardWidgetState();
}

class _CardWidgetState extends State<CardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: MediaQuery.of(context).size.width / 2,
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
              width: 75,
              height: 75,
              child: CachedNetworkImage(imageUrl: widget.model?.image ?? ''),
            ),
          ),
          Text(
            widget.model?.title ?? '',
            softWrap: true,
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              decoration: TextDecoration.none,
            ),
          ),
          // Text(
          //   widget.model?.description ?? '',
          //   style: TextStyle(
          //     color: Colors.black,
          //     fontSize: 16,
          //     decoration: TextDecoration.none,
          //   ),
          // ),
          Padding(
            padding: const EdgeInsets.only(top: 18.0),
            child: Text(
              "${widget.model?.price ?? ''}",
              style: TextStyle(
                color: Colors.red,
                fontSize: 16,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
