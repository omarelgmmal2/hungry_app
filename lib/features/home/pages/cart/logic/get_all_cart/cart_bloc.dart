import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../../../../../core/logic/cache_constants.dart';
import '../../../../../../core/logic/dio_helper.dart';
import '../../../../../../core/logic/helper_methods.dart';
import '../../models/cart_model.dart';
part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvents, CartStates> {
  CartBloc() : super(CartStates()) {
    on<CartEvent>(_getAllCart);
  }

  Future<void> _getAllCart(CartEvent event,Emitter<CartStates>emit)async{
    emit(GetCartLoadingState());
    final response = await DioHelper().getData(
      endPoint: CacheConstants.cartEndPoint,
    );
    if(response.isSuccess){
      final model = GetCartData.fromJson(response.response!.data["data"] ?? []);
      showMsg(response.message,isError: false);
      emit(GetCartSuccessState(list: model.items));
    }else{
      emit(GetCartFailedState(msg: response.message));
    }
  }
}
