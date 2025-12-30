import 'package:freezed_annotation/freezed_annotation.dart';

part 'fails.freezed.dart';

@freezed
class Failure with _$Failure {
  const Failure._(); // Custom metodlar uchun

  // Server xatoliklari
  const factory Failure.serverError({
    String? message,
    int? statusCode,
    dynamic error,
  }) = ServerFailure;

  const factory Failure.unauthorized({
    String? message,
  }) = UnauthorizedFailure;

  const factory Failure.forbidden({
    String? message,
  }) = ForbiddenFailure;

  const factory Failure.notFound({
    String? message,
    String? resource,
  }) = NotFoundFailure;

  const factory Failure.timeout({
    String? message,
  }) = TimeoutFailure;

  // Network xatoliklari
  const factory Failure.noConnection({
    String? message,
  }) = NoConnectionFailure;

  const factory Failure.connectionTimeout({
    String? message,
  }) = ConnectionTimeoutFailure;

  // Validation xatoliklari
  const factory Failure.validationError({
    String? message,
    Map<String, String>? fieldErrors,
  }) = ValidationFailure;

  const factory Failure.invalidData({
    String? message,
    dynamic data,
  }) = InvalidDataFailure;

  const factory Failure.emptyResponse({
    String? message,
  }) = EmptyResponseFailure;

  // Local storage xatoliklari
  const factory Failure.cacheError({
    String? message,
  }) = CacheFailure;

  const factory Failure.storageError({
    String? message,
  }) = StorageFailure;

  // Unexpected xatolik
  const factory Failure.unexpected({
    String? message,
    dynamic error,
    StackTrace? stackTrace,
  }) = UnexpectedFailure;

  // Helper metodlar
  bool get isNetworkError =>
      this is NoConnectionFailure || this is ConnectionTimeoutFailure;

  bool get isServerError =>
      this is ServerFailure ||
          this is UnauthorizedFailure ||
          this is ForbiddenFailure ||
          this is NotFoundFailure;

  String get displayMessage => when(
    serverError: (msg, _, __) => msg ?? 'Server xatoligi',
    unauthorized: (msg) => msg ?? 'Avtorizatsiya xatoligi',
    forbidden: (msg) => msg ?? 'Ruxsat yo\'q',
    notFound: (msg, _) => msg ?? 'Ma\'lumot topilmadi',
    timeout: (msg) => msg ?? 'Vaqt tugadi',
    noConnection: (msg) => msg ?? 'Internet ulanish xatoligi',
    connectionTimeout: (msg) => msg ?? 'Ulanish vaqti tugadi',
    validationError: (msg, _) => msg ?? 'Ma\'lumot noto\'g\'ri',
    invalidData: (msg, _) => msg ?? 'Noto\'g\'ri ma\'lumot',
    emptyResponse: (msg) => msg ?? 'Bo\'sh javob',
    cacheError: (msg) => msg ?? 'Kesh xatoligi',
    storageError: (msg) => msg ?? 'Saqlash xatoligi',
    unexpected: (msg, _, __) => msg ?? 'Kutilmagan xatolik',
  );

  @override
  // TODO: implement message
  String? get message => throw UnimplementedError();
}