import 'package:bloc/bloc.dart';
import 'package:hungry/core/logic/cache_constants.dart';
import 'package:hungry/core/logic/dio_helper.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:hungry/features/home/pages/main/models/Products_model.dart';
import 'package:hungry/features/home/pages/main/models/categories_model.dart';
import 'package:meta/meta.dart';
part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvents, CategoriesStates> {
  CategoriesBloc() : super(CategoriesStates()) {
    on<CategoriesEvent>(_getCategoriesData);
    on<GetProductsByCategoryEvent>(_getProductsByCategory);
  }

  Future<void> _getCategoriesData(
    CategoriesEvent event,
    Emitter<CategoriesStates> emit,
  ) async {
    emit(GetCategoriesLoadingState());
    final response = await DioHelper().getData(
      endPoint: CacheConstants.categoriesEndPoint,
    );
    if (response.isSuccess) {
      final model = CategoriesData.fromJson(response.response!.data);
      // 🟢 إضافة عنصر "All" في أول القائمة
      final updatedList = [
        CategoriesModel(id: 0, name: 'All'),
        ...model.data,
      ];
      showMsg(response.message,isError: false);
      emit(GetCategoriesSuccessState(list: updatedList));
    } else {
      emit(GetCategoriesFailedState(msg: response.message));
    }
  }

/////////////////////////////////////////////////////////

  Future<void> _getProductsByCategory(
      GetProductsByCategoryEvent event,
      Emitter<CategoriesStates> emit,
      ) async {
    emit(GetCategoriesLoadingState());
    final response = await DioHelper().getData(
      endPoint: 'products/${event.categoryId}',
    );

    if (response.isSuccess) {
      final productJson = response.response!.data['data'];
      final product = ProductsModel.fromJson(productJson);
      emit(GetProductsByCategorySuccessState(products: [product]));
    } else {
      emit(GetCategoriesFailedState(msg: response.message));
    }
  }
}
