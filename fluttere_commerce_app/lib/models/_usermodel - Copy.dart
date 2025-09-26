class Usermodel {
  String? uid;
  String? username;
  String? password;
  String? mobile;
  String? email;
  String? address;

  Usermodel(
      {this.uid,
      this.username,
      this.password,
      this.mobile,
      this.email,
      this.address});

  factory Usermodel.fromMap(map) {
    return Usermodel(
        uid: map['uid'],
        username: map['username'],
        password: map['password'],
        mobile: map['mobile'],
        email: map['email'],
        address: map['address']);
  }
  Map<String, dynamic> tomap() {
    return {
      'uid': uid,
      'username': username,
      'password': password,
      'mobile': mobile,
      'email': email,
      'address': address,
    };
  }
}
