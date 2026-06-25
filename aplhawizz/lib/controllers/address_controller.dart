import 'package:get/get.dart';
import '../data/models/address_model.dart';
import '../data/repositories/address_repository.dart';
import 'auth_controller.dart';

class AddressController extends GetxController {
  final AddressRepository _addressRepository;

  AddressController({required AddressRepository addressRepository}) : _addressRepository = addressRepository;

  final RxList<AddressModel> addresses = <AddressModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    try {
      if (Get.find<AuthController>().isLoggedIn) {
        fetchAddresses();
      }
    } catch (_) {}
  }

  Future<void> fetchAddresses() async {
    isLoading.value = true;
    try {
      addresses.assignAll(await _addressRepository.getAddresses());
    } catch (e) {
      Get.snackbar("Error loading addresses", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addAddress(AddressModel address) async {
    isLoading.value = true;
    try {
      await _addressRepository.addAddress(address);
      await fetchAddresses();
      Get.back();
      Get.snackbar("Address Added", "Shipping address saved successfully.", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Add Address Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateAddress(int id, AddressModel address) async {
    isLoading.value = true;
    try {
      await _addressRepository.updateAddress(id, address);
      await fetchAddresses();
      Get.back();
      Get.snackbar("Address Updated", "Shipping address updated successfully.", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Update Address Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAddress(int id) async {
    isLoading.value = true;
    try {
      await _addressRepository.deleteAddress(id);
      await fetchAddresses();
      Get.snackbar("Address Deleted", "Shipping address deleted.", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Delete Address Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
