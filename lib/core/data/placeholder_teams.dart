import 'package:material_ui/material_ui.dart';

import '../models/team.dart';

// TODO: Replace with real teams from the server before release. These are the
// made-up teams from the design.
const List<Team> placeholderTeams = [
  Team(
    id: 'delta',
    name: 'نسور الدلتا',
    lightKit: TeamKit(Color(0xFF3F63FF), Color(0xFFFFFFFF)),
    darkKit: TeamKit(Color(0xFF5B7BFF), Color(0xFFFFFFFF)),
  ),
  Team(
    id: 'upper_egypt',
    name: 'فرسان الصعيد',
    lightKit: TeamKit(Color(0xFF9C1F42), Color(0xFFF4D9B0)),
    darkKit: TeamKit(Color(0xFFD1436B), Color(0xFFF4D9B0)),
  ),
  Team(
    id: 'alexandria',
    name: 'بحارة إسكندرية',
    lightKit: TeamKit(Color(0xFF12A5A0), Color(0xFFFFE07A)),
    darkKit: TeamKit(Color(0xFF12A5A0), Color(0xFFFFE07A)),
  ),
  Team(
    id: 'giza',
    name: 'نجوم الجيزة',
    lightKit: TeamKit(Color(0xFF2A2A2E), Color(0xFFFFC52B)),
    darkKit: TeamKit(Color(0xFFFFC52B), Color(0xFF2A2A2E)),
  ),
  Team(
    id: 'canal',
    name: 'صقور القناة',
    lightKit: TeamKit(Color(0xFFF26B1D), Color(0xFF10183A)),
    darkKit: TeamKit(Color(0xFFF26B1D), Color(0xFFFFFFFF)),
  ),
  Team(
    id: 'mahalla',
    name: 'أسود المحلة',
    lightKit: TeamKit(Color(0xFF58B4E8), Color(0xFF10183A)),
    darkKit: TeamKit(Color(0xFF58B4E8), Color(0xFFFFFFFF)),
  ),
  Team(
    id: 'mansoura',
    name: 'عمالقة المنصورة',
    lightKit: TeamKit(Color(0xFF6B3FA0), Color(0xFFE6D8F5)),
    darkKit: TeamKit(Color(0xFF9A6BD6), Color(0xFFE6D8F5)),
  ),
  Team(
    id: 'aswan',
    name: 'رجال أسوان',
    lightKit: TeamKit(Color(0xFFB5722E), Color(0xFFFFF1DC)),
    darkKit: TeamKit(Color(0xFFB5722E), Color(0xFFFFF1DC)),
  ),
  Team(
    id: 'port_said',
    name: 'موج بورسعيد',
    lightKit: TeamKit(Color(0xFF1E7D4F), Color(0xFFD9F2E3)),
    darkKit: TeamKit(Color(0xFF2FA56C), Color(0xFFD9F2E3)),
  ),
  Team(
    id: 'damietta',
    name: 'شواطئ دمياط',
    lightKit: TeamKit(Color(0xFFE88BA5), Color(0xFF7A1F3D)),
    darkKit: TeamKit(Color(0xFFE88BA5), Color(0xFF7A1F3D)),
  ),
];

Team placeholderTeam(String id) =>
    placeholderTeams.firstWhere((team) => team.id == id);
