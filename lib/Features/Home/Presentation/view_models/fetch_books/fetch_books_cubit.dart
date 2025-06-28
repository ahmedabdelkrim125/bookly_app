import 'package:bloc/bloc.dart';
import 'package:bookly/core/api/api_consumer.dart';
import 'package:meta/meta.dart';

part 'fetch_books_state.dart';

class FetchBooksCubit extends Cubit<FetchBooksState> {
  FetchBooksCubit(this.api) : super(FetchBooksLoading());
  final ApiConsumer api;
}
