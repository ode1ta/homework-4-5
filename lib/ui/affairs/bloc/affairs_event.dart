part of 'affairs_bloc.dart';

sealed class AffairsEvent extends Equatable {
  const AffairsEvent();

  @override
  List<Object> get props => [];
}

final class GetAffairsEvent extends AffairsEvent {}
