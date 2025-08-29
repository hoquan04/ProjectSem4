import 'package:btl_flutter/core/constants/app_icons.dart';
import 'package:btl_flutter/ui/drawer/drawer_page.dart';
import 'package:btl_flutter/ui/home/components/ad_space.dart';
import 'package:btl_flutter/ui/home/components/our_new_item.dart';
import 'package:btl_flutter/ui/home/components/popular_packs.dart';
import 'package:btl_flutter/ui/home/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:btl_flutter/core/constants/app_defaults.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: true,
                centerTitle: true,

                title: SvgPicture.asset(
                  "assets/images/app_logo.svg",
                  height: 32,
                ),
                leading: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).push(
                        MaterialPageRoute(
                          builder: (_) =>  DrawerPage(),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF2F6F3),
                      shape: const CircleBorder(),
                    ),
                    child: SvgPicture.asset(AppIcons.sidebarIcon),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder: (_) => const SearchPage(),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF2F6F3),
                        shape: const CircleBorder(),
                      ),
                      child: SvgPicture.asset(AppIcons.search),
                    ),
                  ),
                ],
              ),
              const SliverToBoxAdapter(
                child: AdSpace(),
              ),
               SliverToBoxAdapter(
                child: PopularPacks(),
              ),
               SliverPadding(
                padding: EdgeInsets.symmetric(vertical: AppDefaults.padding),
                sliver: SliverToBoxAdapter(
                  child: OurNewItem(),
                ),
              ),
            ],
          )
      ),

    );
  }
}
