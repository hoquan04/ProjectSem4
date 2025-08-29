import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/constants.dart';

class PriceAndQuantityRow extends StatefulWidget {
  final double currentPrice;
  final double orginalPrice;
  final int quantity;
  final ValueChanged<int>? onQuantityChanged;

  const PriceAndQuantityRow({
    super.key,
    required this.currentPrice,
    required this.orginalPrice,
    required this.quantity,
    this.onQuantityChanged,
  });

  @override
  State<PriceAndQuantityRow> createState() => _PriceAndQuantityRowState();
}

class _PriceAndQuantityRowState extends State<PriceAndQuantityRow> {
  late int quantity;

  void _increaseQuantity() {
    setState(() {
      quantity++;
    });
    widget.onQuantityChanged?.call(quantity);
  }

  void _decreaseQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
      widget.onQuantityChanged?.call(quantity);
    }
  }

  @override
  void initState() {
    super.initState();
    quantity = widget.quantity;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onQuantityChanged?.call(quantity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        /// Giá hiện tại
        if (widget.orginalPrice > widget.currentPrice)
          Flexible(
            fit: FlexFit.loose,
            child: Text(
              '${widget.currentPrice.toStringAsFixed(0)}đ',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
          ),


        if (widget.orginalPrice > widget.currentPrice)
          const SizedBox(width: AppDefaults.padding / 2),

        /// Giá gốc (gạch ngang)
        Expanded(
          child: Text(
            '${widget.orginalPrice.toStringAsFixed(0)}đ',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ),

        const Spacer(),

        /// Nút tăng giảm số lượng
        Row(
          children: [
            IconButton(
              onPressed: _increaseQuantity,
              icon: SvgPicture.asset(AppIcons.addQuantity),
              constraints: const BoxConstraints(),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '$quantity',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            IconButton(
              onPressed: _decreaseQuantity,
              icon: SvgPicture.asset(AppIcons.removeQuantity),
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ],
    );
  }
}
