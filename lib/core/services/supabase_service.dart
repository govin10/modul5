import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:mj_print/core/models/simple_response_model.dart';

class SupabaseService extends GetxService {
  late final SupabaseClient client;
  final RxBool isConnected = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeSupabase();
  }

  void _initializeSupabase() {
    try {
      client = SupabaseClient(
        'https://lktiufpdkuiqgigntbce.supabase.co',
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxrdGl1ZnBka3VpcWdpZ250YmNlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ1MTE1NjAsImV4cCI6MjA4MDA4NzU2MH0.H5HDplC8iUaaCkKWyrTWlPZbQf1Gv3whBVs6KMxv6To',
      );
      isConnected.value = true;
    } catch (e) {
      print('Error initializing Supabase: $e');
      isConnected.value = false;
    }
  }

  // PERBAIKAN: Return SimpleResponseModel, bukan Map
  Future<SimpleResponseModel> signUp(String email, String password) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
      );
      
      if (response.user != null) {
        return SimpleResponseModel(
          success: true,
          message: 'Registration successful',
          data: {'user': response.user},
        );
      } else {
        return SimpleResponseModel(
          success: false,
          message: 'Registration failed',
        );
      }
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<SimpleResponseModel> signIn(String email, String password) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      
      if (response.user != null) {
        return SimpleResponseModel(
          success: true,
          message: 'Login successful',
          data: {
            'user': response.user,
            'session': response.session,
          },
        );
      } else {
        return SimpleResponseModel(
          success: false,
          message: 'Login failed',
        );
      }
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<void> signOut() async {
    await client.auth.signOut();
  }

  Future<SimpleResponseModel> insertData(
    String table, 
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await client
          .from(table)
          .insert(data)
          .select();
      
      return SimpleResponseModel(
        success: true,
        message: 'Data inserted successfully',
        data: response,
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<SimpleResponseModel> getData(
    String table, {
    String? filter,
    int? limit,
  }) async {
    try {
      dynamic query = client.from(table).select();
      
      if (filter != null) {
        query = query.eq('id', filter);
      }
      
      if (limit != null) {
        query = query.limit(limit);
      }
      
      final response = await query;
      
      return SimpleResponseModel(
        success: true,
        message: 'Data fetched successfully',
        data: response,
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<SimpleResponseModel> updateData(
    String table,
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await client
          .from(table)
          .update(data)
          .eq('id', id)
          .select();
      
      return SimpleResponseModel(
        success: true,
        message: 'Data updated successfully',
        data: response,
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<SimpleResponseModel> deleteData(String table, String id) async {
    try {
      await client
          .from(table)
          .delete()
          .eq('id', id);
      
      return SimpleResponseModel(
        success: true,
        message: 'Data deleted successfully',
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Stream<List<Map<String, dynamic>>> subscribeToTable(String table) {
    return client
        .from(table)
        .stream(primaryKey: ['id'])
        .map((event) => event as List<Map<String, dynamic>>);
  }

  User? get currentUser => client.auth.currentUser;
  Session? get currentSession => client.auth.currentSession;
  bool get isAuthenticated => currentUser != null;
}