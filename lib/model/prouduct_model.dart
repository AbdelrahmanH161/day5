class ProuductModel {
  String name;
  double price;
  String imageurl;
  String dis;

  ProuductModel({
    required this.name,
    required this.dis,
    required this.imageurl,
    this.price = 0.0,
  });
}
