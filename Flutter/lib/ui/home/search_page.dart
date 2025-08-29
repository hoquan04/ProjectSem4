import 'package:btl_flutter/core/components/app_back_button.dart';
import 'package:btl_flutter/core/constants/constants.dart';
import 'package:btl_flutter/core/utils/ui_util.dart';
import 'package:btl_flutter/ui/home/product_filters_dialog.dart';
import 'package:btl_flutter/ui/home/search_result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _searchHistory = [];

  void _onSearch(String keyword) {
    if (keyword.trim().isEmpty) return;

    setState(() {
      if (!_searchHistory.contains(keyword)) {
        _searchHistory.insert(0, keyword);
      }
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchResultPage(keyword: keyword),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _SearchPageHeader(
              controller: _controller,
              onSubmitted: _onSearch,
              onFilterTap: () {
                UiUtil.openBottomSheet(
                  context: context,
                  widget: const ProductFiltersDialog(),
                );
              },
            ),
            const SizedBox(height: 8),
            if (_searchHistory.isNotEmpty)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
                      child: Text(
                        'Lịch sử tìm kiếm',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.only(top: 16),
                        itemCount: _searchHistory.length,
                        separatorBuilder: (_, __) => const Divider(thickness: 0.1),
                        itemBuilder: (context, index) {
                          return SearchHistoryTile(
                            keyword: _searchHistory[index],
                            onTap: () => _onSearch(_searchHistory[index]),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SearchPageHeader extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onSubmitted;
  final VoidCallback onFilterTap;

  const _SearchPageHeader({
    required this.controller,
    required this.onSubmitted,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDefaults.padding),
      child: Row(
        children: [
          const AppBackButton(),
          const SizedBox(width: 16),
          Expanded(
            child: Stack(
              children: [
                Form(
                  child: TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Tìm kiếm sản phẩm',
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(AppDefaults.padding),
                        child: SvgPicture.asset(
                          AppIcons.search,
                          colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                        ),
                      ),
                      prefixIconConstraints: const BoxConstraints(),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search, color: AppColors.primary),
                        onPressed: () {
                          if (controller.text.trim().isNotEmpty) {
                            onSubmitted(controller.text.trim());
                          }
                        },
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    textInputAction: TextInputAction.search,
                    autofocus: true,
                    onFieldSubmitted: onSubmitted,
                  ),
                ),

                // Positioned(
                //   right: 0,
                //   height: 56,
                //   child: SizedBox(
                //     width: 56,
                //     child: ElevatedButton(
                //       onPressed: onFilterTap,
                //       style: ElevatedButton.styleFrom(
                //         shape: RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(8),
                //         ),
                //       ),
                //       child: SvgPicture.asset(AppIcons.filter),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SearchHistoryTile extends StatelessWidget {
  final String keyword;
  final VoidCallback onTap;

  const SearchHistoryTile({
    super.key,
    required this.keyword,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Row(
          children: [
            Text(keyword, style: Theme.of(context).textTheme.bodyMedium),
            const Spacer(),
            SvgPicture.asset(AppIcons.searchTileArrow),
          ],
        ),
      ),
    );
  }
}
