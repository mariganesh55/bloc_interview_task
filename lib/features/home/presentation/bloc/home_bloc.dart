import 'dart:convert';

import 'package:decimal_task/features/home/presentation/bloc/home_event.dart';
import 'package:decimal_task/features/home/presentation/bloc/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../data/cart_model.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  List<CartModel>? cartModel;

  HomeBloc(super.initialState) {
    on<HomeInitialEvent>(_fetchData);
  }

  Future<void> _fetchData(event, emit) async {
    emit(HomeLoadingState());
    cartModel = await fetchData();
    emit(HomeLoadedState());
  }

  Future<List<CartModel>> fetchData() async {
    var url = Uri.https('fakestoreapi.com', 'products');
    var response = await http.get(url);
    var returnResponse = (json.decode(response.body) as List<dynamic>)
        .map((item) => CartModel.fromJson(item as Map<String, dynamic>))
        .toList();

    return returnResponse;
  }
}
