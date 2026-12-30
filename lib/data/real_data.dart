import '../models/movie.dart';

// --- أفلام تجريبية بروابط m3u8 حقيقية ---
final heroBanner = Movie(
  title: 'Big Buck Bunny',
  poster: 'https://peach.blender.org/wp-content/uploads/bbb-splash.png',
  year: 2008,
  rating: 9.5,
  streamUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
);

final categories = [
  CategoryItem('التحميلات', 'download'),
  CategoryItem('مسلسلات', 'series'),
  CategoryItem('أفلام', 'movies'),
  CategoryItem('منوعات', 'misc'),
  CategoryItem('رمضان', 'ramadan'),
];

final rowMovies = [
  Movie(
    title: 'Big Buck Bunny',
    poster: 'https://peach.blender.org/wp-content/uploads/bbb-splash.png',
    episodeBadge: 'فيلم',
    year: 2008, rating: 9.5,
    streamUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
  ),
  Movie(
    title: 'Sintel',
    poster: 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6f/Sintel_poster.jpg/400px-Sintel_poster.jpg',
    episodeBadge: 'فيلم',
    year: 2010, rating: 8.4,
    streamUrl: 'https://bitdash-a.akamaihd.net/content/sintel/hls/playlist.m3u8',
  ),
  Movie(
    title: 'Elephants Dream',
    poster: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Elephants_Dream_Poster.jpg/400px-Elephants_Dream_Poster.jpg',
    episodeBadge: 'فيلم',
    year: 2006, rating: 7.8,
    streamUrl: 'https://test-streams.mux.dev/pts_shift/master.m3u8',
  ),
  Movie(
    title: 'Tears of Steel',
    poster: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/25/Tears_of_Steel_poster.jpg/400px-Tears_of_Steel_poster.jpg',
    episodeBadge: 'فيلم',
    year: 2012, rating: 7.6,
    streamUrl: 'https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8',
  ),
];

final rowSeries = [
  Movie(
    title: 'Apple BipBop',
    poster: 'https://picsum.photos/id/1043/300/450',
    episodeBadge: 'الحلقة 1',
    year: 2024, rating: 8.0,
    streamUrl: 'https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8',
  ),
  Movie(
    title: 'Example HLS',
    poster: 'https://picsum.photos/id/1044/300/450',
    episodeBadge: 'الحلقة 2',
    year: 2024, rating: 7.5,
    streamUrl: 'https://test-streams.mux.dev/test_001/stream.m3u8',
  ),
];

// --- قنوات البث المباشر ---
final liveChannels = [
  Movie(
    title: 'قناة تجريبية 1',
    poster: 'https://picsum.photos/id/1035/300/200',
    streamUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
  ),
  Movie(
    title: 'قناة تجريبية 2',
    poster: 'https://picsum.photos/id/1036/300/200',
    streamUrl: 'https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8',
  ),
  Movie(
    title: 'قناة تجريبية 3',
    poster: 'https://picsum.photos/id/1037/300/200',
    streamUrl: 'https://bitdash-a.akamaihd.net/content/sintel/hls/playlist.m3u8',
  ),
];
