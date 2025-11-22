import 'package:bloc/bloc.dart';
import 'package:hungry/core/logic/cache_constants.dart';
import 'package:hungry/core/logic/dio_helper.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:meta/meta.dart';
import '../../models/add_cart_model.dart';
part 'add_cart_event.dart';
part 'add_cart_state.dart';

class AddCartBloc extends Bloc<AddCartEvents, AddCartStates> {
  AddCartBloc() : super(AddCartStates()) {
    on<AddCartEvent>(_addCart);
  }


  Future<void> _addCart(AddCartEvent event,Emitter<AddCartStates>emit)async{
    emit(AddCartLoadingState());

    final data = {
      "items": [
        {
          "product_id": event.model.productId,
          "quantity": event.model.quantity,
          "spicy": event.model.spicy,
          "toppings": event.model.toppings,
          "side_options": event.model.sideOptions,
        }
      ]
    };

    final response = await DioHelper().sendData(
        endPoint: CacheConstants.cartAddEndPoint,
      data: data,
    );
    if(response.isSuccess){
      showMsg(response.message,isError: false);
      emit(AddCartSuccessState());
    }else{
      emit(AddCartFailedState(msg: response.message));
    }
  }
}
