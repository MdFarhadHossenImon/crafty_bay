import 'package:crafty_bay/app/asset_path.dart';
import 'package:crafty_bay/features/common/ui/controllers/main_bottom_nav_controller.dart';
import 'package:crafty_bay/features/home/ui/widgets/app_bar_icon_button.dart';
import 'package:crafty_bay/features/common/ui/widget/category_item_widget.dart';
import 'package:crafty_bay/features/home/ui/widgets/home_carousel_slider.dart';
import 'package:crafty_bay/features/home/ui/widgets/home_section_header.dart';
import 'package:crafty_bay/features/common/ui/widget/product_item_widget.dart';
import 'package:crafty_bay/features/home/ui/widgets/search_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController productSerachCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(
                height: 16,
              ),
              ProductSearchBar(textEditingController: productSerachCtrl),
              const SizedBox(
                height: 16,
              ),
              const HomeCarouselSlider(),
              HomeSectionHeader(
                title: 'Category',
                ontap: () {
                  Get.find<MainBottomNavController>().routeCategorypage();
                },
              ),
              const SizedBox(
                height: 8,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _getCategoryList(),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              HomeSectionHeader(
                title: 'Populer',
                ontap: () {},
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _getProductList(),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              HomeSectionHeader(
                title: 'Spacial',
                ontap: () {},
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _getProductList(),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              HomeSectionHeader(
                title: 'New',
                ontap: () {},
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _getProductList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _getCategoryList() {
    List<Widget> categoryList = [];
    for (var i = 0; i < 10; i++) {
      categoryList.add(const Padding(
        padding: EdgeInsets.only(right: 8),
        child: CategoryItemWidget(),
      ));
    }
    return categoryList;
  }

  List<Widget> _getProductList() {
    List<Widget> productList = [];
    for (var i = 0; i < 10; i++) {
      productList.add(const Padding(
        padding: EdgeInsets.only(right: 8),
        child: ProductItemWidget(),
      ));
    }
    return productList;
  }

  AppBar buildAppBar() {
    return AppBar(
      title: SvgPicture.asset(AssestPath.navApplogoSvg),
      actions: [
        AppBarIconButtom(
          icon: Icons.person_2_outlined,
          ontap: () {},
        ),
        const SizedBox(
          width: 6,
        ),
        AppBarIconButtom(
          icon: Icons.call,
          ontap: () {},
        ),
        const SizedBox(
          width: 6,
        ),
        AppBarIconButtom(
          icon: Icons.notification_important_outlined,
          ontap: () {},
        )
      ],
    );
  }
}
