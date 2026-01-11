import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:learn19/core/utils/image_util.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.account_box_outlined),
          ),
        ],
        title: Row(
          spacing: 5.0,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Home screen"),
            Icon(
              Icons.home,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.all(
                  Radius.circular(
                    100.0,
                  ),
                ),
                child: Image.network(
                  "https://yandex.kz/images/search?from=tabbar&img_url=https%3A%2F%2Fscontent-hel3-1.cdninstagram.com%2Fv%2Ft51.2885-15%2F263853080_871641710091717_3768835198529056107_n.jpg%3Fstp%3Ddst-jpg_e15_fr_s1080x1080%26_nc_ht%3Dscontent-hel3-1.cdninstagram.com%26_nc_cat%3D109%26_nc_ohc%3D73uh6cPWn2wAX_u8KXs%26edm%3DAABBvjUBAAAA%26ccb%3D7-5%26oh%3D00_AT9q2ohlcwzEXHbJpBXZ2LXCz3mKaAVi4cANhQ0hf1SQcQ%26oe%3D628C872B%26_nc_sid%3D83d603&lr=162&pos=2&rpt=simage&text=real",
                  semanticLabel: "Картина",
                  fit: BoxFit.cover,
                  width: 200.0,
                  height: 200.0,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(Icons.broken_image),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress?.expectedTotalBytes != null) {
                      final int percentage =
                          ((loadingProgress!.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!) *
                                  100)
                              .toInt();

                      log(
                        "$percentage",
                        name: "Progress %:",
                      );
                    }

                    if (loadingProgress?.cumulativeBytesLoaded ==
                        loadingProgress?.expectedTotalBytes) {
                      return child;
                    }

                    return Center(
                      child: CircularProgressIndicator.adaptive(),
                    );
                  },
                ),
              ),
              SvgPicture.asset(
                IconUtil.icon1,
                height: 100.0,
                width: 100.0,
              ),
              SvgPicture.asset(
                IconUtil.icon2,
                height: 100.0,
                width: 100.0,
              ),
              SvgPicture.asset(
                IconUtil.icon3,
                height: 100.0,
                width: 100.0,
              ),
              SvgPicture.network(
                "https://www.svgrepo.com/show/532073/sunrise.svg",
                height: 100.0,
                width: 100.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}