class ModelScreen {
  int id;
  String userName;
  String email;
  String password;
  ModelScreen(this.id, this.userName, this.email, this.password);

  static ModelScreen getToModel(Map<String, dynamic> data) {
    return ModelScreen(
      data["id"],
      data["userName"],
      data["email"],
      data["password"],
    );
  }
}
