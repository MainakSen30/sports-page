import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/post_model.dart';

// Events
abstract class SportsEvent {}

class LoadPosts extends SportsEvent {}
class FilterPosts extends SportsEvent {
  final String category;
  FilterPosts(this.category);
}

// States
abstract class SportsState {}

class SportsLoading extends SportsState {}
class SportsLoaded extends SportsState {
  final List<PostModel> posts;
  final String selectedCategory;
  SportsLoaded(this.posts, this.selectedCategory);
}

// Bloc
class SportsBloc extends Bloc<SportsEvent, SportsState> {
  final List<PostModel> allPosts = [
    PostModel(
      category: 'Cricket',
      imageUrl: 'cricket.png',
      title: 'The Economic times . Piramal in Talks to sell Stakes in Shriram ...',
      date: 'Dec 15, 2021',
    ),
    PostModel(
      category: 'Basket Ball',
      imageUrl: 'basketball.jpg',
      title: 'Basketball News Headline Example ...',
      date: 'Dec 15, 2021',
    ),
  ];

  SportsBloc() : super(SportsLoading()) {
    on<LoadPosts>((event, emit) {
      emit(SportsLoaded(allPosts, 'All'));
    });

    on<FilterPosts>((event, emit) {
      if (event.category == 'All') {
        emit(SportsLoaded(allPosts, 'All'));
      } else {
        final filtered = allPosts
            .where((post) => post.category == event.category)
            .toList();
        emit(SportsLoaded(filtered, event.category));
      }
    });
  }
}
