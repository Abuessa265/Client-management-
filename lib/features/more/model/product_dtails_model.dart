import 'dart:convert';

class ProductDetailsModel {
    bool? status;
    String? message;
    int? code;
    Data? data;

    ProductDetailsModel({
        this.status,
        this.message,
        this.code,
        this.data,
    });

    ProductDetailsModel copyWith({
        bool? status,
        String? message,
        int? code,
        Data? data,
    }) => 
        ProductDetailsModel(
            status: status ?? this.status,
            message: message ?? this.message,
            code: code ?? this.code,
            data: data ?? this.data,
        );

    factory ProductDetailsModel.fromRawJson(String str) => ProductDetailsModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProductDetailsModel.fromJson(Map<String, dynamic> json) => ProductDetailsModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data?.toJson(),
    };
}

class Data {
    int? id;
    String? wineName;
    String? cuvee;
    String? type;
    String? color;
    String? soilType;
    String? harvestAgeing;
    String? food;
    String? tastingNotes;
    String? awards;
    String? image;
    String? companyName;
    String? address;
    String? phone;
    String? email;
    String? website;
    String? status;

    Data({
        this.id,
        this.wineName,
        this.cuvee,
        this.type,
        this.color,
        this.soilType,
        this.harvestAgeing,
        this.food,
        this.tastingNotes,
        this.awards,
        this.image,
        this.companyName,
        this.address,
        this.phone,
        this.email,
        this.website,
        this.status,
    });

    Data copyWith({
        int? id,
        String? wineName,
        String? cuvee,
        String? type,
        String? color,
        String? soilType,
        String? harvestAgeing,
        String? food,
        String? tastingNotes,
        String? awards,
        String? image,
        String? companyName,
        String? address,
        String? phone,
        String? email,
        String? website,
        String? status,
    }) => 
        Data(
            id: id ?? this.id,
            wineName: wineName ?? this.wineName,
            cuvee: cuvee ?? this.cuvee,
            type: type ?? this.type,
            color: color ?? this.color,
            soilType: soilType ?? this.soilType,
            harvestAgeing: harvestAgeing ?? this.harvestAgeing,
            food: food ?? this.food,
            tastingNotes: tastingNotes ?? this.tastingNotes,
            awards: awards ?? this.awards,
            image: image ?? this.image,
            companyName: companyName ?? this.companyName,
            address: address ?? this.address,
            phone: phone ?? this.phone,
            email: email ?? this.email,
            website: website ?? this.website,
            status: status ?? this.status,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        wineName: json["wine_name"],
        cuvee: json["cuvee"],
        type: json["type"],
        color: json["color"],
        soilType: json["soil_type"],
        harvestAgeing: json["harvest_ageing"],
        food: json["food"],
        tastingNotes: json["tasting_notes"],
        awards: json["awards"],
        image: json["image"],
        companyName: json["company_name"],
        address: json["address"],
        phone: json["phone"],
        email: json["email"],
        website: json["website"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "wine_name": wineName,
        "cuvee": cuvee,
        "type": type,
        "color": color,
        "soil_type": soilType,
        "harvest_ageing": harvestAgeing,
        "food": food,
        "tasting_notes": tastingNotes,
        "awards": awards,
        "image": image,
        "company_name": companyName,
        "address": address,
        "phone": phone,
        "email": email,
        "website": website,
        "status": status,
    };
}
