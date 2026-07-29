class AppUser {
  final String uid;
  final String? email;
  final String? username;
  final String? photoUrl;

  const AppUser({required this.uid, this.email, this.username, this.photoUrl});

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'email': email,
        'username': username,
        'photoUrl': photoUrl,
      };

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        uid: json['uid'],
        email: json['email'],
        username: json['username'],
        photoUrl: json['photoUrl'],
      );
}