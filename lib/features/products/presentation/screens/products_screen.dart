import 'package:ecommerce/core/di/service_locator.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/core/widgets/error_indicator.dart';
import 'package:ecommerce/core/widgets/home_screen_app_bar.dart';
import 'package:ecommerce/core/widgets/loading_indicator.dart';
import 'package:ecommerce/features/products/presentation/cubit/product_cubit.dart';
import 'package:ecommerce/features/products/presentation/cubit/product_state.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen();

  @override
  Widget build(BuildContext context) {
    final categoryId = ModalRoute.of(context)?.settings.arguments as int?;
    return BlocProvider(
      create: (context) =>
          serviceLocator<ProductCubit>()..getProducts(categoryId: categoryId),
      child: Scaffold(
        appBar: const HomeScreenAppBar(automaticallyImplyLeading: true),
        body: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return const LoadingIndicatorp();
            } else if (state is GetProductsFailure) {
              return ErrorIndicator(state.message);
            } else if (state is GetProductsSuccess) {
              if (state.products.isEmpty) {
                return const Center(child: Text('No products found'));
              }

              return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 7 / 9,
                ),
                itemBuilder: (_, index) =>
                    ProductItem(product: state.products[index]),
                itemCount: state.products.length,
                padding: EdgeInsets.all(Insets.s16.sp),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
