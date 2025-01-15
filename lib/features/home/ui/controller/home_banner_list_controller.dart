import 'package:get/get.dart';

import '../../../../Services/network_caller/network_caller.dart';
import '../../../../Services/network_caller/network_response.dart';
import '../../../../app/urls.dart';
import '../../data/models/banner_list_model.dart';
import '../../data/models/banner_model.dart';

class HomeBannerListController extends GetxController {
  bool _inProgress = false;

  bool get inProgress => _inProgress;

  BannerListModel? _bannerListModel;

  List<BannerModel> get bannerList => _bannerListModel?.bannerList ?? [];

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> getHomeBannerList() async {
    bool isSuccess = false;
    _inProgress = true;
    update();
    final NetworkResponse response =
    await Get.find<NetworkCaller>().getRequest(Urls.bannerListUrl);
    if (response.isSuccess) {
      _bannerListModel = BannerListModel.fromJson(response.responseData);
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }
    _inProgress = false;
    update();
    return isSuccess;
  }
}