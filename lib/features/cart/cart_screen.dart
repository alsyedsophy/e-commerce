import 'package:e_commerce/core/widgets/loading_widget.dart';
import 'package:e_commerce/core/widgets/primay_button_widget.dart';
import 'package:e_commerce/core/widgets/spacing_widgets.dart';
import 'package:e_commerce/features/cart/cubit/cart_cubit.dart';
import 'package:e_commerce/features/cart/cubit/cart_state.dart';
import 'package:e_commerce/features/cart/widget/cart_item_widget.dart';
import 'package:e_commerce/features/home_screen/widgets/title_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: Container(),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return LoadingWidget(
              height: MediaQuery.of(context).size.height * 0.4,
            );
          }
          if (state is SuccessGetingCart) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeightSpace(20),
                    ...state.cartsModel.products.map((p) {
                      return CartItemWidget(product: p);
                    }).toList(),
                    HeightSpace(20),
                    TitlePriceWidget(title: "Sub Total", price: "1190 \$"),
                    TitlePriceWidget(title: "VAT (16 %)", price: "1190 \$"),
                    TitlePriceWidget(title: "Shipping Fees", price: "1190 \$"),
                    const HeightSpace(20),
                    Divider(),
                    const HeightSpace(20),
                    TotalPriceWidget(title: "Total", price: "1190 \$"),
                    const HeightSpace(20),
                    PrimayButtonWidget(
                      buttonText: "Go To Checkout",
                      trailingIcon: Icon(
                        Icons.payment,
                        color: Colors.white,
                        size: 16.sp,
                      ),
                      onPress: () {},
                    ),
                    const HeightSpace(20),
                  ],
                ),
              ),
            );
          }
          if (state is ErrorGetingCart) {
            return Center(child: Text(state.error));
          }
          return Container(child: Center(child: Text("Something error")));
        },
      ),
    );
  }
}
