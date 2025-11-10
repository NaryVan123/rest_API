import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';

import 'package:rest_api_using_factry/models/results.dart';

part 'homepage_event.dart';
part 'homepage_state.dart';

class HomepageBloc extends Bloc<HomepageEvent, HomepageState> {
  HomepageBloc() : super(HomepageState()) {
    on<HomepageStartEventHandler>(_onHomePageStartEventHandler);
  }

  void _onHomePageStartEventHandler(HomepageStartEventHandler event, Emitter<HomepageState> emit) async {
    emit(state.copyWith(isLoading: true));

    try {
      final result = await fetchPost();
      emit(state.copyWith(result: result, isLoading: false));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false));
    }
  }

  Future<List<Results>> fetchPost() async {
    final dio = Dio();
    final response = await dio.get('https://randomuser.me/api/?results=10');

    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      final List<dynamic> data = response.data['results'];
      return data.map((json) => Results.fromJson(json)).toList();
    } else {
      // If that call was not successful, throw an error.
      throw Exception('Failed to load post');
    }
  }
}
