const _dayNames = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];

const _monthNames = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

/// [weekday]: 1 = Senin ... 7 = Minggu.
String dayName(int weekday) => _dayNames[weekday - 1];

String formatLongDate(DateTime d) =>
    '${dayName(d.weekday)}, ${d.day} ${_monthNames[d.month - 1]} ${d.year}';

String formatShortDate(DateTime d) =>
    '${d.day} ${_monthNames[d.month - 1].substring(0, 3)} ${d.year}';
