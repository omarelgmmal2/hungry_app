import 'package:bloc/bloc.dart';
import 'package:hungry/features/home/pages/main/models/side_options_model.dart';
import 'package:meta/meta.dart';
import '../../../../../../core/logic/cache_constants.dart';
import '../../../../../../core/logic/dio_helper.dart';
import '../../../../../../core/logic/helper_methods.dart';
part 'side_options_event.dart';
part 'side_options_state.dart';

class SideOptionsBloc extends Bloc<SideOptionsEvents, SideOptionsStates> {
  SideOptionsBloc() : super(SideOptionsStates()) {
    on<SideOptionsEvent>(_getSideOptionsData);
  }

  Future<void> _getSideOptionsData(
      SideOptionsEvents event,
      Emitter<SideOptionsStates> emit,
      ) async {
    emit(GetSideOptionsLoadingState());
    final response = await DioHelper().getData(
      endPoint: CacheConstants.sideOptionsEndPoint,
    );
    if (response.isSuccess) {
      final model = SideOptionsData.fromJson(response.response!.data);
      showMsg(response.message,isError: false);
      emit(GetSideOptionsSuccessState(list: model.data));
    } else {
      emit(GetSideOptionsFailedState(msg: response.message));
    }
  }
}
