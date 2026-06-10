sealed class UiState<T> {}

class Success<T> extends UiState<T> {
  final T data;
  Success(this.data);
}

class Fail<T> extends UiState<T> {
  final String message;
  Fail(this.message);
}

class Loading<T> extends UiState<T> {
  Loading();
}
