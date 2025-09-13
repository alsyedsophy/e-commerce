import 'package:e_commerce/core/routing/app_routes.dart';
import 'package:e_commerce/core/styling/app_colors.dart';
import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/core/widgets/custom_text_field.dart';
import 'package:e_commerce/core/widgets/loading_widget.dart';
import 'package:e_commerce/core/widgets/spacing_widgets.dart';
import 'package:e_commerce/features/home_screen/cubits/category%20cubit/categories_cubit.dart';
import 'package:e_commerce/features/home_screen/cubits/category%20cubit/categories_state.dart';
import 'package:e_commerce/features/home_screen/cubits/products%20cubit/product_cubit.dart';
import 'package:e_commerce/features/home_screen/cubits/products%20cubit/product_state.dart';
import 'package:e_commerce/features/home_screen/models/product_model.dart';
import 'package:e_commerce/features/home_screen/widgets/category_item_widget.dart';
import 'package:e_commerce/features/home_screen/widgets/product_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCat = 'All';
  @override
  void initState() {
    context.read<CategoriesCubit>().getCategories();
    context.read<ProductCubit>().getAllProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeightSpace(28),
          SizedBox(
            width: 335.w,
            child: Text("Discover", style: AppStyles.primaryHeadLinesStyle),
          ),
          const HeightSpace(16),
          Row(
            children: [
              CustomTextField(width: 270.w, hintText: "Search For Clothes"),
              const WidthSpace(8),
              Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(Icons.search, color: Colors.white),
              ),
            ],
          ),
          const HeightSpace(16),
          BlocBuilder<CategoriesCubit, CategoriesState>(
            builder: (context, state) {
              if (state is CateroriesSuccess) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: state.categories.categories.map((cat) {
                      return CategoryItemWidget(
                        categoryName: cat,
                        onTap: () {
                          setState(() {
                            selectedCat = cat;
                            selectedCat == "All"
                                ? context.read<ProductCubit>().getAllProducts()
                                : context
                                      .read<ProductCubit>()
                                      .getCategoryProducts(cat);
                          });
                        },

                        isSelected: selectedCat == cat,
                      );
                    }).toList(),
                  ),
                );
              }
              return SizedBox.shrink();
            },
          ),

          const HeightSpace(16),
          BlocBuilder<ProductCubit, ProductsState>(
            builder: (context, state) {
              if (state is ProductsLoading) {
                return LoadingWidget(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height * 0.4,
                );
              }
              if (state is ProductsError) {
                return Text(state.error);
              }
              if (state is ProductsSuccess) {
                List<ProductModel> products = state.products;
                return Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primaryColor,
                    backgroundColor: Colors.white,
                    onRefresh: () async {
                      selectedCat == "All"
                          ? context.read<ProductCubit>().getAllProducts()
                          : context.read<ProductCubit>().getCategoryProducts(
                              selectedCat,
                            );
                    },
                    child: AnimationLimiter(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 8.sp,
                          crossAxisSpacing: 16.sp,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          ProductModel product = products[index];
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            columnCount: 2,
                            duration: Duration(milliseconds: 500),
                            child: SlideAnimation(
                              verticalOffset: 100,
                              child: FadeInAnimation(
                                child: ProductItemWidget(
                                  title: product.title,
                                  price: "${product.price} \$",
                                  imageUrl: product.image,
                                  onTap: () {
                                    GoRouter.of(context).pushNamed(
                                      AppRoutes.productScreen,
                                      extra: product,
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              }
              return Text("Something Error");
            },
          ),
        ],
      ),
    );
  }
}
