import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_api_using_factry/blocs/homepage/homepage_bloc.dart';
import 'package:rest_api_using_factry/models/results.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Results> results = [];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomepageBloc()..add(HomepageStartEventHandler()),
      child: Scaffold(
        backgroundColor: Colors.amber.shade50,
        appBar: AppBar(
          title: Text('Rest API, using factory', textAlign: TextAlign.center),
          backgroundColor: Colors.amber,
          foregroundColor: Colors.black,
          elevation: 3,
        ),

        body: BlocBuilder<HomepageBloc, HomepageState>(
          builder: (context, state) {
            if (state.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state.errorMessage != null) {
              return Text(state.errorMessage ?? '');
            }
            return ListView.builder(
              itemCount: state.result?.length ?? 0,
              itemBuilder: (context, index) {
                final result = state.result?[index];
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: ListTile(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    tileColor: Colors.amber.shade100,
                    subtitleTextStyle: TextStyle(color: state.result?[index].gender == 'male' ? Colors.deepOrange : Colors.orange),
                    leading: ClipRRect(borderRadius: BorderRadius.circular(100), child: Image.network(result?.picture.thumbnail ?? '')),
                    title: Text('${result?.name.first ?? ''} ${result?.name.last ?? ''} (${result?.gender ?? ''})'),
                    subtitle: Text(result?.email ?? ''),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
