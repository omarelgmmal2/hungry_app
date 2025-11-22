import 'package:bloc/bloc.dart';
import 'package:hungry/core/logic/cache_constants.dart';
import 'package:hungry/core/logic/dio_helper.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:meta/meta.dart';
part 'remove_cart_event.dart';
part 'remove_cart_state.dart';

class RemoveCartBloc extends Bloc<RemoveCartEvents, RemoveCartStates> {
  RemoveCartBloc() : super(RemoveCartStates()) {
    on<RemoveCartEvent>(_removeCartItem);
  }

  Future<void> _removeCartItem(RemoveCartEvent event,Emitter<RemoveCartStates>emit)async{
    emit(RemoveCartLoadingState());
    final response = await DioHelper().deleteData(endPoint: "${CacheConstants.cartRemoveEndPoint}${event.id}");
    if(response.isSuccess){
      showMsg(response.message,isError: false);
      emit(RemoveCartSuccessState());
    }else{
      emit(RemoveCartFailedState(msg: response.message));
    }
  }
}
