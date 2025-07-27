import '../../datasource/models/advertisement_model.dart';

class AdvertisementResponseApi {
  String message;
  List<AdvertisementModel> data;

  AdvertisementResponseApi({required this.message, required this.data});

  factory AdvertisementResponseApi.fromJson(Map<String, dynamic> json) =>
      AdvertisementResponseApi(
        message: json["message"],
        data: List<AdvertisementModel>.from(
          json["data"].map((x) => AdvertisementModel.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}
