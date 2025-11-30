import 'package:get/get.dart';
import 'package:mj_print/core/services/supabase_service.dart';
import 'package:mj_print/core/models/simple_response_model.dart';
import 'package:mj_print/core/models/order_model.dart';

class OrderProvider extends GetxService {
  final SupabaseService _supabaseService = Get.find();

  // Create new order
  Future<SimpleResponseModel> createOrder(OrderModel order) async {
    return await _supabaseService.insertData('orders', order.toJson());
  }

  // Get all orders
  Future<SimpleResponseModel> getOrders() async {
    return await _supabaseService.getData('orders');
  }

  // Get orders by user ID
  Future<SimpleResponseModel> getOrdersByUserId(String userId) async {
    try {
      final response = await _supabaseService.client
          .from('orders')
          .select()
          .eq('customer_id', userId)
          .order('orderDate', ascending: false);
      
      return SimpleResponseModel(
        success: true,
        message: 'Orders fetched successfully',
        data: response,
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  // Get order by ID
  Future<SimpleResponseModel> getOrderById(String orderId) async {
    return await _supabaseService.getData('orders', filter: orderId);
  }

  // Update order status
  Future<SimpleResponseModel> updateOrderStatus(
    String orderId, 
    String status,
  ) async {
    return await _supabaseService.updateData(
      'orders',
      orderId,
      {'status': status},
    );
  }

  // Cancel order
  Future<SimpleResponseModel> cancelOrder(String orderId) async {
    return await updateOrderStatus(orderId, 'cancelled');
  }

  // Delete order
  Future<SimpleResponseModel> deleteOrder(String orderId) async {
    return await _supabaseService.deleteData('orders', orderId);
  }

  // Get order history with pagination
  Future<SimpleResponseModel> getOrderHistory({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final from = (page - 1) * limit;
      final to = from + limit - 1;

      final response = await _supabaseService.client
          .from('orders')
          .select()
          .range(from, to)
          .order('orderDate', ascending: false);
      
      return SimpleResponseModel(
        success: true,
        message: 'Order history fetched',
        data: response,
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  // Get orders by status
  Future<SimpleResponseModel> getOrdersByStatus(String status) async {
    try {
      final response = await _supabaseService.client
          .from('orders')
          .select()
          .eq('status', status)
          .order('orderDate', ascending: false);
      
      return SimpleResponseModel(
        success: true,
        message: 'Orders fetched by status',
        data: response,
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  // Real-time order updates
  Stream<List<Map<String, dynamic>>> getOrderUpdates() {
    return _supabaseService.subscribeToTable('orders');
  }
}