int hitungGajiBersih({
  required int gajiPokok,
  int tunjangan = 0,
  required double potonganPersen,
}) {
  if (gajiPokok < 0) throw ArgumentError.value(gajiPokok, 'gajiPokok');
  if (tunjangan < 0) throw ArgumentError.value(tunjangan, 'tunjangan');
  if (potonganPersen < 0 || potonganPersen > 100) {
    throw ArgumentError.value(potonganPersen, 'potonganPersen');
  }
  final bruto = gajiPokok + tunjangan;
  return (bruto - bruto * potonganPersen / 100).round();
}

String? validasiEmail(String? value) {
  if (value == null || value.trim().isEmpty) return 'Email tidak boleh kosong';
  final email = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  return email.hasMatch(value.trim()) ? null : 'Format email tidak valid';
}

double hitungProgress(int selesai, int total) {
  if (total <= 0) return 0;
  return (selesai / total).clamp(0, 1).toDouble();
}

String formatRupiah(int nilai) {
  final negatif = nilai < 0;
  final digits = nilai.abs().toString();
  final formatted = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  return '${negatif ? '-' : ''}Rp $formatted';
}
