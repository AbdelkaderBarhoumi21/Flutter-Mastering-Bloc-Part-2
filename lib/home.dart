import 'package:bloc_mastering/bloc/post_bloc.dart';
import 'package:bloc_mastering/bloc/post_event.dart';
import 'package:bloc_mastering/bloc/post_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    context.read<PostBloc>().add(FecthPostEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Note App")),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          if (state is PostLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PostLoaded) {
            return ListView.builder(
              itemCount: state.data.length,

              itemBuilder: (context, index) {
                return ListTile(
                  subtitle: Text("${state.data[index]['id']}"),
                  title: Text(state.data[index]['title']),
                );
              },
            );
          } else if (state is PostError) {
            return InkWell(
              onTap: () {
                context.read<PostBloc>().add(FecthPostEvent());
              },
              child: Text("Error try Again"),
            );
          } else {
            return Text("data -----");
          }
        },
      ),
    );
  }
}
