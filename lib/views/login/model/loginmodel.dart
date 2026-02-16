class LoginModel {
  bool? status;
  String? message;
  String? token;
  String? onlineToken;
  Data? data;

  LoginModel(
      {this.status, this.message, this.token, this.onlineToken, this.data});

  LoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    token = json['token'];
    onlineToken = json['online_token'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    data['token'] = token;
    data['online_token'] = onlineToken;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  User? user;

  Data({this.user});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ?  User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? slack;
  String? userCode;
  String? name;
  String? image;
  String? mobileNumber;
  String? email;
  String? password;
  int? status;
  String? onlineToken;
  String? fcmToken;
  String? createdBy;
  String? updatedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  List<Addresses>? addresses;

  User(
      {this.id,
      this.slack,
      this.userCode,
      this.name,
      this.image,
      this.mobileNumber,
      this.email,
      this.password,
      this.status,
      this.onlineToken,
      this.fcmToken,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.addresses});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    slack = json['slack'];
    userCode = json['user_code'];
    name = json['name'];
    image = json['image'];
    mobileNumber = json['mobile_number'];
    email = json['email'];
    password = json['password'];
    status = json['status'];
    onlineToken = json['online_token'];
    fcmToken = json['fcm_token'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    if (json['addresses'] != null) {
      addresses = <Addresses>[];
      json['addresses'].forEach((v) {
        addresses!.add( Addresses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['slack'] = slack;
    data['user_code'] = userCode;
    data['name'] = name;
    data['image'] = image;
    data['mobile_number'] = mobileNumber;
    data['email'] = email;
    data['password'] = password;
    data['status'] = status;
    data['online_token'] = onlineToken;
    data['fcm_token'] = fcmToken;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    if (addresses != null) {
      data['addresses'] = addresses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Addresses {
  int? id;
  String? slack;
  String? userCode;
  String? address;
  int? status;
  int? createdBy;
  String? updatedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Addresses(
      {this.id,
      this.slack,
      this.userCode,
      this.address,
      this.status,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Addresses.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    slack = json['slack'];
    userCode = json['user_code'];
    address = json['address'];
    status = json['status'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['slack'] = slack;
    data['user_code'] = userCode;
    data['address'] = address;
    data['status'] = status;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}