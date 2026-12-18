import 'package:scam_shield/core/base/base_view_model.dart';
import 'package:scam_shield/features/home/model/home_feature_model.dart';

/// ViewModel for Screen 11 (Home Dashboard).
class HomeViewModel extends BaseViewModel {
  List<HomeFeatureModel> get quickCheckers => HomeFeatureModel.quickCheckers;

  // TODO: Firebase Firestore - Load user's recent scan summary or alert banner.
}
