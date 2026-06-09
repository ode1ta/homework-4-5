import 'package:bloc/bloc.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:equatable/equatable.dart';
import 'package:lesson_05/data/models/affairs_model.dart';
import 'package:lesson_05/data/services/affairs_api_service.dart';

part 'affairs_event.dart';
part 'affairs_state.dart';

class AffairsBloc extends Bloc<AffairsEvent, AffairsState> {
  final AffairsApiService apiService = AffairsApiService();
  AffairsBloc() : super(AffairsInitial()) {
    on<AffairsEvent>((event, emit) async {
      try {
        emit(LoadingAffairState());
        final affairs = await apiService.getAffairs();
        emit(LoadedAffairState(listAffairs: affairs));
      } catch (error, stackTrace) {
        Talker().handle(error, stackTrace);
        emit(ErrorAffairState());
      }
    });
  }
}
