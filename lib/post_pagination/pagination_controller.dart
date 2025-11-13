import 'package:flutter/material.dart';
import 'package:shaded_image_masj/post_pagination/pagination_repository.dart';
import 'package:shaded_image_masj/post_pagination/post_model.dart';

class PaginationController extends ChangeNotifier {
  final _postService = PaginationRepository();

  List<PostModel> _posts = [];

  bool _isLoading = false;
  bool _hasMore = true;
  int _page = 1;
  final int _limit = 5;

  List<PostModel> get posts => _posts;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;

  Future<void> fetchPosts() async {
    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    notifyListeners();
    try {
      List<PostModel> newPosts = await _postService.fetchPosts(_page, _limit);
      if (newPosts.isEmpty) {
        _hasMore = false;
      } else {
        _posts.addAll(newPosts);
        _page++;
      }
    } catch (e, stackTrace) {
      print(stackTrace);
      print("Error fetching posts: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
