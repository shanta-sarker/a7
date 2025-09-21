import 'package:supabase_flutter/supabase_flutter.dart';

class ClassDatabase {
  final SupabaseClient supabase = Supabase.instance.client;
  final String tableName = 'classes';

  // Create / Insert a new class with user_id
  Future<void> createClass(String subject, String day, String time) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception("User not signed in");

    final response = await supabase.from(tableName).insert({
      'subject': subject,
      'day': day,
      'time': time,
      'user_id': userId,
    });

    print("Insert response: $response");
  }

 
  Future<List<dynamic>> getClasses() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await supabase
        .from(tableName)
        .select()
        .eq('user_id', userId); 

    return response;
  }
}
