class Welcome {
  final int? totalCount;
  final int? page;
  final int? perPage;
  final List<Datum>? data;

  Welcome({
    this.totalCount,
    this.page,
    this.perPage,
    this.data,
  });

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    totalCount: json["total_count"],
    page: json["page"],
    perPage: json["per_page"],
    data: json["data"] == null
        ? []
        : List<Datum>.from(
      json["data"].map((x) => Datum.fromJson(x)),
    ),
  );
}

class Datum {
  final String? id;
  final String? description;
  final Assets? assets;

  Datum({
    this.id,
    this.description,
    this.assets,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"].toString(),
    description: json["description"],
    assets: json["assets"] == null
        ? null
        : Assets.fromJson(json["assets"]),
  );
}

class Assets {
  final Preview? preview;
  final Preview? preview600;
  final Preview? preview1000;
  final Preview? preview1500;

  Assets({
    this.preview,
    this.preview600,
    this.preview1000,
    this.preview1500,
  });

  factory Assets.fromJson(Map<String, dynamic> json) => Assets(
    preview: json["preview"] == null
        ? null
        : Preview.fromJson(json["preview"]),
    preview600: json["preview_600"] == null
        ? null
        : Preview.fromJson(json["preview_600"]),
    preview1000: json["preview_1000"] == null
        ? null
        : Preview.fromJson(json["preview_1000"]),
    preview1500: json["preview_1500"] == null
        ? null
        : Preview.fromJson(json["preview_1500"]),
  );
}

class Preview {
  final String? url;

  Preview({this.url});

  factory Preview.fromJson(Map<String, dynamic> json) =>
      Preview(url: json["url"]);
}
