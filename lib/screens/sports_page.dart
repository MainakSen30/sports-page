import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/sports_bloc.dart';
import '../widgets/post_card.dart';
import '../models/post_model.dart';

class SportsPage extends StatelessWidget {
  const SportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SportsBloc()..add(LoadPosts()),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 113, 0, 117),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 113, 0, 117),
          elevation: 0,
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          title: const Text(
            "Sports",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildCategoryTabs(context),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<SportsBloc, SportsState>(
                  builder: (context, state) {
                    if (state is SportsLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    } else if (state is SportsLoaded) {
                      return ListView.builder(
                        itemCount: state.posts.length,
                        itemBuilder: (context, index) {
                          PostModel post = state.posts[index];
                          return PostCard(post: post);
                        },
                      );
                    } else {
                      return const Center(child: Text('No posts available'));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs(BuildContext context) {
    return BlocBuilder<SportsBloc, SportsState>(
      builder: (context, state) {
        String selected = 'All';
        if (state is SportsLoaded) selected = state.selectedCategory;

        final categories = ['All', 'Cricket', 'Basket Ball'];

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: categories.map((cat) {
              final isSelected = cat == selected;

              return GestureDetector(
                onTap: () => context.read<SportsBloc>().add(FilterPosts(cat)),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.red : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected ? Colors.red : Colors.white24,
                      width: 0,
                    ),
                  ),
                  child: Text(
                    cat,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
