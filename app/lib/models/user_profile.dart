// Profile row linked to the auth user. Table: profiles.
class UserProfile {
  final String id; // auth user id (uuid in Supabase)
  final String displayName;
  final String email;
  final String? phone;
  final String? avatarName;
  final String role; // user | admin
  final bool isActive;

  const UserProfile({
    required this.id,
    required this.displayName,
    required this.email,
    this.phone,
    this.avatarName,
    this.role = 'user',
    this.isActive = true,
  });

  bool get isAdmin => role == 'admin';

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: (json['id'] ?? '').toString(),
      displayName: (json['display_name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      phone: json['phone']?.toString(),
      avatarName: json['avatar_name']?.toString(),
      role: (json['role'] ?? 'user').toString(),
      isActive: json['is_active'] != false && json['is_active'] != 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'display_name': displayName,
      'email': email,
      'phone': phone,
      'avatar_name': avatarName,
      'role': role,
      'is_active': isActive,
    };
  }
}
