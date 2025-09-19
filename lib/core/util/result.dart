sealed class Result<E, V> {
  const Result();
  T fold<T>(T Function(E l) left, T Function(V r) right);
}

class Err<E, V> extends Result<E, V> {
  final E error;
  const Err(this.error);

  @override
  T fold<T>(T Function(E l) left, T Function(V r) right) => left(error);
}

class Ok<E, V> extends Result<E, V> {
  final V value;
  const Ok(this.value);

  @override
  T fold<T>(T Function(E l) left, T Function(V r) right) => right(value);
}
