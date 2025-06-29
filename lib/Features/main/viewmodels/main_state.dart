// ignore_for_file: must_be_immutable

part of 'main_cubit.dart';

@immutable
abstract class MainState {}

class MainInitial extends MainState {}

class TabChangedState extends MainState {
 final int index;
  TabChangedState(this.index);
}
