part of 'affairs_bloc.dart';

sealed class AffairsState extends Equatable {
  const AffairsState();

  @override
  List<Object> get props => [];
}

final class AffairsInitial extends AffairsState {}

final class LoadedAffairState extends AffairsState {
  LoadedAffairState({required this.listAffairs});

  final List<AffairsModel> listAffairs;
}

final class LoadingAffairState extends AffairsState {}

final class ErrorAffairState extends AffairsState {}
