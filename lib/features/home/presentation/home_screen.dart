import 'package:decimal_task/features/home/presentation/Widgets/card_widget.dart';
import 'package:decimal_task/features/home/presentation/bloc/home_bloc.dart';
import 'package:decimal_task/features/home/presentation/bloc/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/home_event.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeBloc _homeBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _homeBloc = BlocProvider.of<HomeBloc>(context);
    _homeBloc.add(HomeInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer(
      bloc: _homeBloc,
      builder: (context, state) {
        if (state is HomeInitialState || state is HomeLoadingState) {
          return Center(child: CircularProgressIndicator());
        }
        return GridView.builder(
          itemCount: _homeBloc.cartModel?.length ?? 0,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            // childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return CardWidget(_homeBloc.cartModel?[index]);
          },
        );
      },
      listener: (context, state) {},
    );
  }
}
