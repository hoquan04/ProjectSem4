import 'package:btl_flutter/ui/cart/components/checkout_payment_card_tile.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants.dart';


class PaymentSystem extends StatelessWidget {
  final Function(String method) onChanged;
  final String selected;

  const PaymentSystem({super.key, required this.onChanged, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDefaults.padding,
            vertical: AppDefaults.padding / 2,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Select Payment System',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: Colors.black),
            ),
          ),
        ),
        SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              PaymentCardTile(
                label: 'Master Card',
                icon: AppIcons.masterCard,
                onTap: () => onChanged('Master Card'),
                isActive: selected == 'Master Card',
              ),
              PaymentCardTile(
                label: 'Paypal',
                icon: AppIcons.paypal,
                onTap: () => onChanged('Paypal'),
                isActive: selected == 'Paypal',
              ),
              PaymentCardTile(
                label: 'Cash On Delivery',
                icon: AppIcons.cashOnDelivery,
                onTap: () => onChanged('Cash On Delivery'),
                isActive: selected == 'Cash On Delivery',
              ),
            ],
          ),
        )
      ],
    );
  }
}
