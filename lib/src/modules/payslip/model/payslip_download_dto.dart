/// App-side input for a PDF download: the period names the file. Never goes on
/// the wire.
class PayslipDownloadDto {
  final String period;

  const PayslipDownloadDto({required this.period});

  factory PayslipDownloadDto.fake() =>
      const PayslipDownloadDto(period: '2026-11');

  @override
  bool operator ==(Object other) =>
      other is PayslipDownloadDto && other.period == period;

  @override
  int get hashCode => period.hashCode;
}
