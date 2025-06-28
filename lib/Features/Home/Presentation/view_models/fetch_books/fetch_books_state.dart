part of 'fetch_books_cubit.dart';

@immutable
abstract class FetchBooksState {}

class FetchBooksInitial extends FetchBooksState {}

class FetchBooksLoading extends FetchBooksState {}

class FetchBooksSuccess extends FetchBooksState {}

class FetchBooksFailure extends FetchBooksState {
  final String massage;

  FetchBooksFailure({required this.massage});
}
