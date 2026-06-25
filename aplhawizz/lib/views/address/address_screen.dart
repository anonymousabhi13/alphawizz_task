import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../controllers/address_controller.dart';
import '../../data/models/address_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final addressController = Get.find<AddressController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Addresses"),
      ),
      body: Obx(() {
        if (addressController.isLoading.value && addressController.addresses.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (addressController.addresses.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_off_outlined, size: 72, color: AppColors.textMuted.withOpacity(0.5)),
                const SizedBox(height: 16),
                const Text("No shipping addresses saved", style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => _showAddressForm(context, null),
                  child: const Text("Add New Address"),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: addressController.addresses.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final address = addressController.addresses[index];
            return Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Row(
                  children: [
                    Text(address.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(width: 8),
                    if (address.isDefault)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text("DEFAULT", style: TextStyle(color: AppColors.primary, fontSize: 9, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Text("${address.addressLine1}, ${address.addressLine2 ?? ''}"),
                    Text("${address.city}, ${address.state}, ${address.country} - ${address.postalCode}"),
                    const SizedBox(height: 4),
                    Text("Mobile: ${address.mobile}", style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined, color: AppColors.primary),
                      onPressed: () => _showAddressForm(context, address),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      onPressed: () => addressController.deleteAddress(address.id),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            text: "ADD NEW ADDRESS",
            onPressed: () => _showAddressForm(context, null),
          ),
        ),
      ),
    );
  }

  void _showAddressForm(BuildContext context, AddressModel? address) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(text: address?.name ?? '');
    final mobileController = TextEditingController(text: address?.mobile ?? '');
    final line1Controller = TextEditingController(text: address?.addressLine1 ?? '');
    final line2Controller = TextEditingController(text: address?.addressLine2 ?? '');
    final cityController = TextEditingController(text: address?.city ?? '');
    final stateController = TextEditingController(text: address?.state ?? '');
    final countryController = TextEditingController(text: address?.country ?? 'USA');
    final postalController = TextEditingController(text: address?.postalCode ?? '');
    final isDefaultVal = (address?.isDefault ?? false).obs;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            top: 24,
            left: 24,
            right: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address == null ? "Add Shipping Address" : "Edit Shipping Address",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: nameController,
                    labelText: "Receiver Name",
                    validator: (v) => v == null || v.isEmpty ? "Name is required" : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: mobileController,
                    labelText: "Mobile Number",
                    keyboardType: TextInputType.phone,
                    validator: (v) => v == null || v.isEmpty ? "Mobile number is required" : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: line1Controller,
                    labelText: "Address Line 1",
                    validator: (v) => v == null || v.isEmpty ? "Address line 1 is required" : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: line2Controller,
                    labelText: "Address Line 2 (Optional)",
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: cityController,
                          labelText: "City",
                          validator: (v) => v == null || v.isEmpty ? "City is required" : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomTextField(
                          controller: stateController,
                          labelText: "State",
                          validator: (v) => v == null || v.isEmpty ? "State is required" : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: countryController,
                          labelText: "Country",
                          validator: (v) => v == null || v.isEmpty ? "Country is required" : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomTextField(
                          controller: postalController,
                          labelText: "Postal Code",
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? "Postal Code is required" : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Obx(() => CheckboxListTile(
                        title: const Text("Set as default shipping address"),
                        value: isDefaultVal.value,
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        onChanged: (val) {
                          isDefaultVal.value = val ?? false;
                        },
                      )),
                  const SizedBox(height: 24),
                  CustomButton(
                    text: address == null ? "SAVE ADDRESS" : "UPDATE ADDRESS",
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        final newAddress = AddressModel(
                          id: address?.id ?? 0,
                          userId: address?.userId ?? 0,
                          name: nameController.text.trim(),
                          mobile: mobileController.text.trim(),
                          addressLine1: line1Controller.text.trim(),
                          addressLine2: line2Controller.text.trim().isEmpty ? null : line2Controller.text.trim(),
                          city: cityController.text.trim(),
                          state: stateController.text.trim(),
                          country: countryController.text.trim(),
                          postalCode: postalController.text.trim(),
                          isDefault: isDefaultVal.value,
                        );

                        final controller = Get.find<AddressController>();
                        if (address == null) {
                          controller.addAddress(newAddress);
                        } else {
                          controller.updateAddress(address.id, newAddress);
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
