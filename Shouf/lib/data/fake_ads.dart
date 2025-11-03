import '../models/ad_model.dart';

List<AdModel> fakeAds = [
  AdModel(
    id: '1',
    categoryId: '1',
    title: 'تويوتا كورولا 2018',
    description: 'عداد قليل، بحالة ممتازة، السعر قابل للتفاوض.',
    images: ['assets/images/placeholder.png'],
    contactNumber: '0599123456',
    views: 12,
    pageName: 'معرضر',
    pageProfileImage: 'assets/images/profile1.png',
  ),
  AdModel(
    id: '2',
    categoryId: '2',
    title: 'شقة للبيع',
    description: '3 غرف وصالون في موقع ممتاز',
    images: ['assets/images/placeholder.png'],
    views: 250,
    pageName: 'معرض',
    contactNumber: '0599123456',
    pageProfileImage: 'assets/images/profile1.png',
  ),
  AdModel(
    id: '3',
    categoryId: '3',
    title: 'iPhone 12',
    description: 'بحالة الوكالة، مع كامل الملحقات',
    images: ['assets/images/placeholder.png', 'assets/images/placeholder.png'],
    views: 300,
    contactNumber: '0599123456',
    pageName: 'معرض سيارات الناصر',
    pageProfileImage: 'assets/images/profile1.png',
  ),
];
