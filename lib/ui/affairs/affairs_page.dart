import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_05/ui/affairs/bloc/affairs_bloc.dart';

class AffairsPage extends StatefulWidget {
  const AffairsPage({super.key});

  @override
  State<AffairsPage> createState() => _AffairsPageState();
}

class _AffairsPageState extends State<AffairsPage> {
  final AffairsBloc _affairsBloc = AffairsBloc();
  @override
  void initState() {
    _affairsBloc.add(GetAffairsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Affair list',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white
      ),
      body: BlocBuilder<AffairsBloc, AffairsState>(
        bloc: _affairsBloc,
        builder: (context, state) {
          if (state is LoadedAffairState) {
            return ListView.builder(
              itemCount: state.listAffairs.length,
              itemBuilder: (context, index) {
                final affair = state.listAffairs[index];

                return ListTile(
                  title: Text(affair.todo),
                  trailing: Icon(
                    affair.completed
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                  ),
                );
              },
            );
          }
          if (state is ErrorAffairState) {
            return Text(
              'Error',
              style: TextStyle(fontSize: 36, color: Colors.red),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
