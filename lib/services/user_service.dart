import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<UserModel>> fetchUsers() async {
    try {
      // Sử dụng GetOptions(source: Source.server) để ép buộc lấy dữ liệu từ server,
      // tránh việc lấy dữ liệu từ cache khi không có mạng.
      QuerySnapshot snapshot = await _firestore
          .collection('users')
          .get(const GetOptions(source: Source.server));

      return snapshot.docs
          .map((doc) => UserModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      // Re-throw để UI có thể bắt và hiển thị thông báo lỗi
      rethrow;
    }
  }
}
