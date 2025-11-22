import 'package:bloc/bloc.dart';
import 'package:hungry/features/home/pages/main/models/toppings_model.dart';
import 'package:meta/meta.dart';
import '../../../../../../core/logic/cache_constants.dart';
import '../../../../../../core/logic/dio_helper.dart';
import '../../../../../../core/logic/helper_methods.dart';
part 'toppings_event.dart';
part 'toppings_state.dart';

class ToppingsBloc extends Bloc<ToppingsEvents, ToppingsStates> {
  ToppingsBloc() : super(ToppingsStates()) {
    on<ToppingsEvent>(_getToppingsData);
  }

  Future<void> _getToppingsData(
      ToppingsEvent event,
      Emitter<ToppingsStates> emit,
      ) async {
    emit(GetToppingsLoadingState());
    final response = await DioHelper().getData(
      endPoint: CacheConstants.toppingsEndPoint,
    );
    if (response.isSuccess) {
      final model = ToppingsData.fromJson(response.response!.data);
      showMsg(response.message,isError: false);
      emit(GetToppingsSuccessState(list: model.data));
    } else {
      emit(GetToppingsFailedState(msg: response.message));
    }
  }
}
