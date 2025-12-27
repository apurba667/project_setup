
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../const/const.dart';




class CoreService extends GetConnect {
  final getStorageInstance = GetStorage();

  Future<dynamic> getWithoutAuth({required String url}) async {
    var data = await get(url);
    log("response code : ${data.status.code} :: $url :: Response ::${jsonEncode(data.body)} ");
    if (data.status.code == null) {
      return null;
    }

    // ! When status code is 401
    if (data.status.isUnauthorized) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> getWithAuth({required String url}) async {
    var token = await GetStorage()
        .read(StorageKeys.accessToken); //get access token from local storage
    HeaderModel headerModel = HeaderModel(authorization: "Bearer $token");

    ///debugPrint("Url : $url");
    var data = await get(url, headers: headerModel.toHeader());
    log("Url : $url :: Header : ${headerModel.toJson()} :: response code:: ${data.statusCode} response : ${jsonEncode(data.body)} ");
    // ! When status code is 401
    if (data.status.isUnauthorized) {
      // ToastUtils.showErrorToast(data.body['message']);
      return 401;
    } else if (data.status.hasError) {
      //ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      //ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> postWithoutAuth(
      {Map<String, dynamic>? body, required String url}) async {
    var data = await post(url, body);
    // var data = await post(url, FormData(body!)); //*This is used for passing the body as form data
    log("$url :: body :: ${jsonEncode(body)}:: response code : ${data.status.code} :: response : ${jsonEncode(data.body)}");
    // ! When status code is 401
    if (data.status.isUnauthorized) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else if (data.status.hasError) {
      //ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }
  Future<dynamic> postWithoutAuthFields({
    Map<String, String>? body,
    required String url,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    // Add fields
    request.fields.addAll(body ?? {});

    // Send the request
    http.StreamedResponse response = await request.send();

    // Handle the response
    var data = await http.Response.fromStream(response);
    log("$url :: body :: ${jsonEncode(body)}:: response code : ${data.statusCode} :: response : ${data.body}");

    if (response.statusCode == 200) {
      return jsonDecode(data.body);
    } else if (response.statusCode == 401) {
      ToastUtils.showErrorToast(jsonDecode(data.body)['message']);
      return null;
    } else if (response.statusCode == 500) {
      ToastUtils.showErrorToast(jsonDecode(data.body)['message']);
      return null;
    } else if (response.statusCode == 404) {
      ToastUtils.showErrorToast(jsonDecode(data.body)['error']);
      return null;
    } else {
      ToastUtils.showErrorToast(jsonDecode(data.body)['message']);
      return null;
    }
  }
  Future<dynamic> postWithAuth(
      {Map<String, dynamic>? body,
        Map<String, dynamic>? bodyRaw,
        required String url}) async {
    var token = await GetStorage()
        .read(StorageKeys.accessToken);
    HeaderModel headerModel = HeaderModel(authorization: "Bearer $token");
    Response data;
    if (body == null) {
      data = await post(url, null, headers: headerModel.toHeader());
    } else {
      data = await post(url, body, headers: headerModel.toHeader());
    }

    if (kDebugMode) {
      print("request body:: ${jsonEncode(body)}");
    }

    if (data.status.code == null) {
      ToastUtils.showErrorToast("Server couldn't be respond");
      return null;
    }

    // ! When status code is 401
    if (data.status.isUnauthorized) {
      // ToastUtils.showErrorToast(data.body['message']);
      return 401;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> putWithoutAuth(
      {Map<String, dynamic>? body, required String url}) async {
    var data = await put(url, body);
    // var data = await post(url, FormData(body!)); //This is used for passing the body as form data
    log("response code : ${data.status.code} :: $url :: response : ${data.body}");
    // ! When status code is 401
    if (data.status.isUnauthorized) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> putWithAuth(
      {Map<String, dynamic>? body, required String url}) async {
    var token = await GetStorage()
        .read(StorageKeys.accessToken); //get access token from local storage
    HeaderModel headerModel = HeaderModel(authorization: "Bearer $token");
    Response data;
    if (body == null) {
      data = await put(url, null, headers: headerModel.toHeader());
    } else {
      data = await put(url, body, headers: headerModel.toHeader());
    }
    log("response code : ${data.status.code} :: $url :: response : ${jsonEncode(data.body)} :: Header : ${headerModel.toJson()}");

    // ! When status code is 401
    if (data.status.isUnauthorized) {
      // ToastUtils.showErrorToast(data.body['message']);
      return 401;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> putFileWithoutAuth({
    required List<int> upload,
    required String filename,
    required String url,
    required String key,
  }) async {
    final image = MultipartFile(
      upload,
      // contentType: "multipart/form-data",
      filename: filename,
    );
    debugPrint(url);
    debugPrint(filename);

    var data = await put(
      url,
      FormData({
        key: image,
      }),
    );
    log(data.statusCode.toString());
    log(data.body.toString());

    // ! When status code is 401
    if (data.status.isUnauthorized) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> postFileWithAuth({
    required List<int> upload,
    required String filename,
    required String url,
    required String key,
  }) async {
    var token = await GetStorage()
        .read(StorageKeys.accessToken); //get access token from local storage
    HeaderModel headerModel = HeaderModel(authorization: "Bearer $token");
    log("Header : ${headerModel.toJson()}");
    debugPrint("Url : $url");

    final image = MultipartFile(
      upload,
      // contentType: "multipart/form-data",
      filename: filename,
      // contentType: "image/jpg"
    );
    debugPrint(url);
    debugPrint(filename);

    var data = await post(
        url,
        FormData({
          key: image,
        }),
        headers: headerModel.toHeaderFileUpload());
    log(data.statusCode.toString());
    log(data.body.toString());

    // ! When status code is 401
    if (data.status.isUnauthorized) {
      return 401;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> deleteWithAuth(
      {Map<String, dynamic>? body, required String url}) async {
    var token = await GetStorage()
        .read(StorageKeys.accessToken); //get access token from local storage
    HeaderModel headerModel = HeaderModel(authorization: "Bearer $token");
    log("Header : ");
    debugPrint("Url : $url");
    var data = await delete(url, headers: headerModel.toHeader());
    log("response : ${data.body}");
    log("response code : ${data.status.code} :: $url");

    // ! When status code is 401
    if (data.status.isUnauthorized) {
      // ToastUtils.showErrorToast(data.body['message']);
      return 401;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> deleteWithoutAuth(
      {Map<String, dynamic>? body, required String url}) async {
    debugPrint("Url : $url");
    var data = await delete(url);
    log("response : ${data.body}");
    log("response code : ${data.status.code} :: $url");
    // ! When status code is 401
    if (data.status.isUnauthorized) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  Future<dynamic> patchWithAuth(
      {Map<String, dynamic>? body, required String url}) async {
    var token = await GetStorage()
        .read(StorageKeys.accessToken); //get access token from local storage
    HeaderModel headerModel = HeaderModel(authorization: "Bearer $token");
    log("Header : ");
    debugPrint("Url : $url");
    var data = await patch(url, body, headers: headerModel.toHeader());
    log("response : ${data.body}");
    log("response code : ${data.status.code} :: $url");

    // ! When status code is 401
    if (data.status.isUnauthorized) {
      // ToastUtils.showErrorToast(data.body['message']);
      return 401;
    } else if (data.status.hasError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is 500
    else if (data.status.isServerError) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    }
    // ! When status code is null
    else if (data.status.connectionError) {
      ToastUtils.showErrorToast(data.body['message'] ?? AppLabels.genericErrorMessage);
      return null;
    }
    // ! When status code is 404
    else if (data.status.isNotFound) {
      ToastUtils.showErrorToast(data.body['message']);
      return null;
    } else {
      return data.body;
    }
  }

  // Payment intent API
  Future<dynamic> postWithoutAuthStripe(
      {required Map<String, String> body, required String url}) async {
    debugPrint("Url : $url");
    // log("Body : $body");
    var header = {
      'Authorization':
      'Bearer sk_test_51MGXiCCofXSXiR4nqzKDYP6O23vWZtqowAV0qvuGNg2ZGM40nABKPEgtZF8HbAR5458XPuWtH7fwCbqIEsh8tpCw00xDW6Tp3L',
      'Content-Type': 'application/x-www-form-urlencoded'
    };
    debugPrint("header:: $header");
    var data = http.Request(
        'POST', Uri.parse('https://api.stripe.com/v1/payment_intents'));
    data.bodyFields = body;
    data.headers.addAll(header);
    var response = await data.send();

    if (response.statusCode == 401) {
      ToastUtils.showErrorToast('Unauthorized access');
      return null;
    }
    // ! When status code is 500
    else if (response.statusCode == 500) {
      ToastUtils.showErrorToast('Server error');
      return null;
    }
    // ! When status code is 404
    else if (response.statusCode == 404) {
      ToastUtils.showErrorToast('Not found, try again later');
      return null;
    } else {
      return utf8.decode(await response.stream.first);
    }
  }
}