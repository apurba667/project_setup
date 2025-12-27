class HeaderModel {
  String? authorization;
  String? responseType;
  String? actionType;
  String? getCount;

  HeaderModel(
      {required this.authorization,
        this.responseType,
        this.actionType,
        this.getCount});

  factory HeaderModel.fromJson(Map<String, dynamic> json) => HeaderModel(
    authorization: json["Authorization"],
  );

  Map<String, dynamic> toJson() => {
    "Authorization": authorization,
  };
  Map<String, String> toHeader() => {
    "Authorization": authorization ?? " ",
    "Content-Type": "application/json"
  };

  Map<String, String> toHeaderFileUpload() => {
    "Authorization": authorization ?? " ",
    // "Content-Type": "multipart/form-data",
    //"Content-Type": "multipart-formdata"
  };
  Map<String, String> toHeaderFileExport() => {
    "Authorization": authorization ?? "",
    // "x-responsetype": "base64_file",
    //"Content-Type": "multipart-formdata"
  };

  Map<String, String> toHeaderbulkUpload() => {
    "Authorization": authorization ?? "",
    "response-type": responseType ?? '',
    "action-type": actionType ?? '',
    "get-count": getCount ?? 'false'
  };
}