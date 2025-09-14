abstract class UseCase<Type, Params> {
  Future<void> call({
    Params? params,
    required Function(Type data) onSuccess,
    required Function(dynamic) onError,
  });
}
