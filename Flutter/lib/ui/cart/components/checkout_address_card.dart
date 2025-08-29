import 'package:btl_flutter/core/components/title_and_action_button.dart';
import 'package:btl_flutter/ui/cart/components/checkout_address_selector.dart';
import 'package:flutter/material.dart';

class AddressSelector extends StatelessWidget {
  final Function(String address, String phone) onChanged;
  final String selectedAddress;
  final String phone;

  const AddressSelector({
    super.key,
    required this.onChanged,
    required this.selectedAddress,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndActionButton(
          title: 'Select Delivery Address',
          actionLabel: 'Add New',
          onTap: () {},
          isHeadline: false,
        ),
        AddressCard(
          label: 'Home Address',
          phoneNumber: '(309) 071-111-222',
          address: '123 Home Street',
          isActive: selectedAddress == '123 Home Street',
          onTap: () {
            onChanged('123 Home Street', '(309) 071-111-222');
          },
        ),
        AddressCard(
          label: 'Office Address',
          phoneNumber: '(309) 071-9396-939',
          address: '1749 Custom Road, Chhatak',
          isActive: selectedAddress == '1749 Custom Road, Chhatak',
          onTap: () {
            onChanged('1749 Custom Road, Chhatak', '(309) 071-9396-939');
          },
        )
      ],
    );
  }
}
