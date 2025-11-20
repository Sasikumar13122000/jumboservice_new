
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/svg.dart';


class ImageOpenFullScrn extends StatefulWidget {
  ImageOpenFullScrn({super.key,
    this.ImageURL});

  var ImageURL;

  @override
  State<ImageOpenFullScrn> createState() => _ImageOpenFullScrnState();
}

class _ImageOpenFullScrnState extends State<ImageOpenFullScrn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: GestureDetector(
        child: Center(
          child: Hero(
            tag: "",
            child: Image.network(
              // height: height/25,
              // cacheHeight: MediaQuery.of(context).size.height,
              // cacheWidth: MediaQuery.of(context).size.width,
              //   cacheHeight: 500,
              //   cacheWidth: 250,
              // 'http://51.141.10.178:8000/scaled_f1495b7f-3714-4c1a-ae64-4c26b2e0b1958719719294055259657.jpg'
              widget.ImageURL,
            ),
          ),
        ),
        onTap: () {
          Navigator.pop(context);
        },
      ),

    );
  }
}


/*class ImageOpenFullScrn extends StatelessWidget {
  ImageOpenFullScrn({super.key,
  this.ImageURL});

  var ImageURL;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: GestureDetector(
        child: Center(
          child: Hero(
            tag: "",
            child: Image.network(
              // height: height/25,
              // cacheHeight: MediaQuery.of(context).size.height,
              // cacheWidth: MediaQuery.of(context).size.width,
              //   cacheHeight: 500,
              //   cacheWidth: 250,
              // 'http://51.141.10.178:8000/scaled_f1495b7f-3714-4c1a-ae64-4c26b2e0b1958719719294055259657.jpg'
                ImageURL,
            ),
          ),
        ),
        onTap: () {
          Navigator.pop(context);
        },
      ),
        *//*body: CachedNetworkImage(
          key: const Key('banner_image'),
          imageUrl: 'http://51.141.10.178:8000/scaled_f1495b7f-3714-4c1a-ae64-4c26b2e0b195871971929405525965711.jpg',
          // radius: Dimens.ten,
          // width: Dimens.eighty,
          // height: Dimens.eighty,
          // borderWidth: 0.0,
          errorWidget: (context, url, dynamic error) => Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: SvgPicture.asset(
              "assets/gallery.png",
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              fit: BoxFit.fill,
            ),
            *//**//*decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(radius!)),
              border: Border.all(
                width: borderWidth ?? 0.0,
                color: borderColor ?? Colors.transparent,
              ),
            ),*//**//*
          ),
        )*//*
    );
  }
}*/
