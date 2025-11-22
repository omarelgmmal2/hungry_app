import 'package:bloc/bloc.dart';
import 'package:hungry/features/home/pages/main/models/Products_model.dart';
import 'package:meta/meta.dart';
import '../../../../../../core/logic/cache_constants.dart';
import '../../../../../../core/logic/dio_helper.dart';
import '../../../../../../core/logic/helper_methods.dart';
part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvents, ProductsStates> {
  ProductsBloc() : super(ProductsStates()) {
    on<ProductsEvent>(_getProductData);
  }

  Future<void> _getProductData(
      ProductsEvent event,
      Emitter<ProductsStates> emit,
      ) async {
    emit(GetProductsLoadingState());
    final response = await DioHelper().getData(
      endPoint: CacheConstants.productsEndPoint,
    );
    if (response.isSuccess) {
      final model = ProductsData.fromJson(response.response!.data);
      showMsg(response.message,isError: false);
      emit(GetProductsSuccessState(list: model.data));
    } else {
      emit(GetProductsFailedState(msg: response.message));
    }
  }
}
