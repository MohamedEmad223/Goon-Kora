import 'models/lineup_player.dart';
import 'models/match_details.dart';
import 'models/match_event.dart';
import 'models/match_stat.dart';

// TODO: Replace with real details from the server before release. These are the
// made-up details from the design, which only cover one match.
MatchDetails placeholderMatchDetails(String matchId) =>
    matchId == 'delta-alexandria' ? _details : const MatchDetails();

final _details = MatchDetails(
  events: const [
    GoalEvent(
      minute: 63,
      side: TeamSide.home,
      scorer: 'علي رمزي',
      assist: 'كريم الشامي',
    ),
    SubstitutionEvent(
      minute: 58,
      side: TeamSide.home,
      playerIn: 'علي رمزي',
      playerOut: 'حسام نبيل',
    ),
    GoalEvent(
      minute: 44,
      side: TeamSide.away,
      scorer: 'مروان عادل',
      assist: 'سيف الجندي',
    ),
    YellowCardEvent(minute: 31, side: TeamSide.away, player: 'طارق منصور'),
    GoalEvent(
      minute: 12,
      side: TeamSide.home,
      scorer: 'كريم الشامي',
      assist: 'يوسف حمدي',
    ),
  ],
  stats: const [
    MatchStat(label: 'نسبة الاستحواذ', home: 56, away: 44),
    MatchStat(label: 'التسديدات', home: 11, away: 7),
    MatchStat(label: 'على المرمى', home: 5, away: 3),
    MatchStat(label: 'التمريرات', home: 342, away: 268),
    MatchStat(label: 'الركنيات', home: 6, away: 2),
    MatchStat(label: 'الفاولات', home: 8, away: 12),
  ],
  homeLineup: _lineup(const [
    (1, 'فتحي'),
    (2, 'جابر'),
    (4, 'رشوان'),
    (5, 'الديب'),
    (3, 'مدحت'),
    (8, 'حمدي'),
    (6, 'سليم'),
    (10, 'الشامي'),
    (7, 'شوقي'),
    (19, 'رمزي'),
    (11, 'وجدي'),
  ]),
  awayLineup: _lineup(const [
    (16, 'البنا'),
    (12, 'حلمي'),
    (5, 'منصور'),
    (15, 'زكي'),
    (3, 'فؤاد'),
    (6, 'الجندي'),
    (14, 'صبري'),
    (8, 'نصار'),
    (17, 'لطفي'),
    (9, 'عادل'),
    (20, 'بدوي'),
  ]),
);

/// A 4-3-3, from the goalkeeper to the forwards.
const List<(double, double)> _formation = [
  (0.50, 0.871),
  (0.86, 0.671),
  (0.62, 0.700),
  (0.38, 0.700),
  (0.14, 0.671),
  (0.78, 0.451),
  (0.50, 0.485),
  (0.22, 0.451),
  (0.82, 0.202),
  (0.50, 0.129),
  (0.18, 0.202),
];

List<LineupPlayer> _lineup(List<(int, String)> players) => [
      for (final (index, (number, name)) in players.indexed)
        LineupPlayer(
          number: number,
          name: name,
          x: _formation[index].$1,
          y: _formation[index].$2,
        ),
    ];
