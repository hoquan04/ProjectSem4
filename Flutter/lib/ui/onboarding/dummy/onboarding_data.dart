import '../../../core/constants/app_images.dart';
import 'onboarding_model.dart';

class OnboardingData {
  static List<OnboardingModel> items = [
    OnboardingModel(
      imageUrl: AppImages.onboarding1,
      headline: 'Duyệt qua tất cả danh mục',
      description:
      'Khám phá các sản phẩm đa dạng phù hợp với nhu cầu của bạn một cách dễ dàng.',
    ),
    OnboardingModel(
      imageUrl: AppImages.onboarding2,
      headline: 'Ưu đãi và giảm giá hấp dẫn',
      description:
      'Nhận ngay những khuyến mãi tốt nhất mỗi ngày khi mua sắm trên ứng dụng.',
    ),
    OnboardingModel(
      imageUrl: AppImages.onboarding3,
      headline: 'Giao hàng trong 30 phút',
      description:
      'Chúng tôi giao hàng nhanh chóng đến tận tay bạn chỉ trong vòng 30 phút.',
    ),
  ];
}
