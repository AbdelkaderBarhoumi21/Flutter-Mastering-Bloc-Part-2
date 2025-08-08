import 'dart:convert';

import 'package:bloc_mastering/bloc/post_event.dart';
import 'package:bloc_mastering/bloc/post_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class PostBloc extends Bloc<PostEvent, PostState> {
  // init with PostLoading
  PostBloc() : super(PostLoading()) {
    on<FecthPostEvent>((event, emit) async {
      Future fecthData() async {
        emit(PostLoading());
        try {
          final response = await http.get(
            Uri.parse("https://jsonplaceholder.typicode.com/posts"),
          );

          if (response.statusCode == 200) {
            final List data = json.decode(response.body);
            emit(PostLoaded(data));
          }
        } catch (e) {
          emit(PostError("Error: $e"));
        }
      }
    });
  }
}
