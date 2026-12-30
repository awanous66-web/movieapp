import '../models/movie.dart';

final heroBanner = Movie(
  title: 'عهد الدم',
  poster: 'https://picsum.photos/id/1011/800/450',
  streamUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
);

final categories = [
  CategoryItem('التحميلات', 'download'),
  CategoryItem('مسلسلات', 'series'),
  CategoryItem('أفلام', 'movies'),
  CategoryItem('منوعات', 'misc'),
  CategoryItem('رمضان', 'ramadan'),
];

final rowMixed = [
  Movie(title: 'كلية بانت 4', poster: 'https://picsum.photos/id/1005/300/450', episodeBadge: 'الحلقة 15', year: 2023, rating: 8),
  Movie(title: 'مانفر', poster: 'https://picsum.photos/id/1006/300/450', episodeBadge: 'الحلقة 47', year: 2026, rating: 7),
  Movie(title: 'القلوب', poster: 'https://picsum.photos/id/1007/300/450', episodeBadge: 'الحلقة 13', year: 2026, rating: 7),
];

final rowForeign = [
  Movie(title: 'Manifest S2', poster: 'https://picsum.photos/id/1015/300/450', episodeBadge: 'الحلقة 13', year: 2026, rating: 7),
  Movie(title: 'Call Saul S5', poster: 'https://picsum.photos/id/1016/300/450', episodeBadge: 'الحلقة 8', year: 2025, rating: 9),
  Movie(title: 'Bob Hearts Abishola S1', poster: 'https://picsum.photos/id/1018/300/450', episodeBadge: 'الحلقة 19', year: 2026, rating: 7),
];

final rowTurkish = [
  Movie(title: 'AFILI AŞK', poster: 'https://picsum.photos/id/1020/300/450'),
  Movie(title: 'فيلم تركي', poster: 'https://picsum.photos/id/1021/300/450'),
];

final liveChannels = [
  Movie(title: 'قناة سورية', poster: 'https://picsum.photos/id/1035/300/200', streamUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8'),
  Movie(title: 'قناة عربية', poster: 'https://picsum.photos/id/1036/300/200', streamUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8'),
];
