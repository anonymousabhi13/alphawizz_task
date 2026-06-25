import '../../core/constants/api_endpoints.dart';
import '../../core/network/dio_client.dart';
import '../models/address_model.dart';

class AddressRepository {
  final DioClient _dioClient;

  AddressRepository({required DioClient dioClient}) : _dioClient = dioClient;

  Future<List<AddressModel>> getAddresses() async {
    final response = await _dioClient.get(ApiEndpoints.addresses);
    final list = response.data['data'] as List;
    return list.map((a) => AddressModel.fromJson(a)).toList();
  }

  Future<AddressModel> addAddress(AddressModel address) async {
    final response = await _dioClient.post(
      ApiEndpoints.addresses,
      data: address.toJson(),
    );
    return AddressModel.fromJson(response.data['data']);
  }

  Future<AddressModel> updateAddress(int id, AddressModel address) async {
    final response = await _dioClient.put(
      '${ApiEndpoints.addresses}/$id',
      data: address.toJson(),
    );
    return AddressModel.fromJson(response.data['data']);
  }

  Future<void> deleteAddress(int id) async {
    await _dioClient.delete('${ApiEndpoints.addresses}/$id');
  }
}
