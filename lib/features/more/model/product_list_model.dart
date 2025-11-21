import 'dart:convert';

class ProductlistModel {
    bool? status;
    String? message;
    int? code;
    Data? data;

    ProductlistModel({
        this.status,
        this.message,
        this.code,
        this.data,
    });

    ProductlistModel copyWith({
        bool? status,
        String? message,
        int? code,
        Data? data,
    }) => 
        ProductlistModel(
            status: status ?? this.status,
            message: message ?? this.message,
            code: code ?? this.code,
            data: data ?? this.data,
        );

    factory ProductlistModel.fromRawJson(String str) => ProductlistModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProductlistModel.fromJson(Map<String, dynamic> json) => ProductlistModel(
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
    int? currentPage;
    List<Datum>? data;
    String? firstPageUrl;
    int? from;
    int? lastPage;
    String? lastPageUrl;
    List<Link>? links;
    dynamic nextPageUrl;
    String? path;
    int? perPage;
    dynamic prevPageUrl;
    int? to;
    int? total;

    Data({
        this.currentPage,
        this.data,
        this.firstPageUrl,
        this.from,
        this.lastPage,
        this.lastPageUrl,
        this.links,
        this.nextPageUrl,
        this.path,
        this.perPage,
        this.prevPageUrl,
        this.to,
        this.total,
    });

    Data copyWith({
        int? currentPage,
        List<Datum>? data,
        String? firstPageUrl,
        int? from,
        int? lastPage,
        String? lastPageUrl,
        List<Link>? links,
        dynamic nextPageUrl,
        String? path,
        int? perPage,
        dynamic prevPageUrl,
        int? to,
        int? total,
    }) => 
        Data(
            currentPage: currentPage ?? this.currentPage,
            data: data ?? this.data,
            firstPageUrl: firstPageUrl ?? this.firstPageUrl,
            from: from ?? this.from,
            lastPage: lastPage ?? this.lastPage,
            lastPageUrl: lastPageUrl ?? this.lastPageUrl,
            links: links ?? this.links,
            nextPageUrl: nextPageUrl ?? this.nextPageUrl,
            path: path ?? this.path,
            perPage: perPage ?? this.perPage,
            prevPageUrl: prevPageUrl ?? this.prevPageUrl,
            to: to ?? this.to,
            total: total ?? this.total,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        currentPage: json["current_page"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
    };
}

class Datum {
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

    Datum({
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

    Datum copyWith({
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
        Datum(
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

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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

class Link {
    String? url;
    String? label;
    bool? active;

    Link({
        this.url,
        this.label,
        this.active,
    });

    Link copyWith({
        String? url,
        String? label,
        bool? active,
    }) => 
        Link(
            url: url ?? this.url,
            label: label ?? this.label,
            active: active ?? this.active,
        );

    factory Link.fromRawJson(String str) => Link.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
    );

    Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
    };
}
