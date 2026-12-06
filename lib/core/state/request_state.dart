/// Minimal async request state: initial / loading / success(data) / error(msg).
sealed class RequestState<T> {
  const RequestState();

  const factory RequestState.isInitial() = RequestInitial<T>;
  const factory RequestState.isLoading() = RequestLoading<T>;
  const factory RequestState.isSuccess(T data) = RequestSuccess<T>;
  const factory RequestState.isError(String message) = RequestError<T>;

  bool get isInitial => this is RequestInitial<T>;
  bool get isLoading => this is RequestLoading<T>;
  bool get isSuccess => this is RequestSuccess<T>;
  bool get isError => this is RequestError<T>;

  T? get data => switch (this) {
    RequestSuccess<T>(:final data) => data,
    _ => null,
  };

  String? get errorMessage => switch (this) {
    RequestError<T>(:final message) => message,
    _ => null,
  };
}

final class RequestInitial<T> extends RequestState<T> {
  const RequestInitial();
  @override
  bool operator ==(Object other) => other is RequestInitial<T>;
  @override
  int get hashCode => (RequestInitial).hashCode;
}

final class RequestLoading<T> extends RequestState<T> {
  const RequestLoading();
  @override
  bool operator ==(Object other) => other is RequestLoading<T>;
  @override
  int get hashCode => (RequestLoading).hashCode;
}

final class RequestSuccess<T> extends RequestState<T> {
  @override
  final T data;
  const RequestSuccess(this.data);
  @override
  bool operator ==(Object other) =>
      other is RequestSuccess<T> && other.data == data;
  @override
  int get hashCode => Object.hash(RequestSuccess, data);
}

final class RequestError<T> extends RequestState<T> {
  final String message;
  const RequestError(this.message);
  @override
  bool operator ==(Object other) =>
      other is RequestError<T> && other.message == message;
  @override
  int get hashCode => Object.hash(RequestError, message);
}
