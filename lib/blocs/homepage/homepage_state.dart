part of 'homepage_bloc.dart';

class HomepageState {
  final List<Results>? result;
  final String? errorMessage;
  final bool isLoading;

  HomepageState({this.result, this.errorMessage, this.isLoading = false});

  HomepageState copyWith({List<Results>? result, String? errorMessage, bool? isLoading}) {
    return HomepageState(result: result ?? this.result, errorMessage: errorMessage ?? this.errorMessage, isLoading: isLoading ?? this.isLoading);
  }
}
