import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/social_feeds_post_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class PollFeedWidget extends StatefulWidget {
  final SocialFeedsPostModel post;

  const PollFeedWidget({super.key, required this.post});

  @override
  State<PollFeedWidget> createState() => _PollFeedWidgetState();
}

class _PollFeedWidgetState extends State<PollFeedWidget> {
  late Map<String, int> _localPollVotes;
  late Map<String, String> _localUserReactions;
  bool _isVoting = false;
  String? _votingOption;
  late SocialFeedsPostController _controller;
  Worker? _postsWorker;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<SocialFeedsPostController>();
    // Initialize local state from the post
    _localPollVotes = Map<String, int>.from(widget.post.pollVotes ?? {});
    _localUserReactions = Map<String, String>.from(widget.post.userReactions);

    // Listen to controller changes to update local state
    _postsWorker = ever(_controller.posts, (posts) {
      if (mounted) {
        final updatedPost = posts.firstWhereOrNull(
          (post) => post.id == widget.post.id,
        );
        if (updatedPost != null) {
          setState(() {
            _localPollVotes = Map<String, int>.from(
              updatedPost.pollVotes ?? {},
            );
            _localUserReactions = Map<String, String>.from(
              updatedPost.userReactions,
            );
          });
        }
      }
    });
  }

  @override
  void dispose() {
    // Clean up the worker to prevent memory leaks
    _postsWorker?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId =
        Get.find<UserProfileController>().userProfile.value?.userUID;
    final currentNookID =
        Get.find<NookDataHomeController>().nookModel.value?.docID;
    final hasVoted = _localUserReactions.containsKey(currentUserId);
    final selectedOption = _localUserReactions[currentUserId];

    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: List.generate(widget.post.pollOptions?.length ?? 0, (
              index,
            ) {
              final option = widget.post.pollOptions![index];
              final votes = _localPollVotes[option] ?? 0;
              final totalVotes = _localPollVotes.values.fold(
                0,
                (a, b) => a + b,
              );
              final isSelected = selectedOption == option;
              final isVotingThisOption = _isVoting && _votingOption == option;

              final double percentage =
                  totalVotes > 0 ? (votes / totalVotes) * 100 : 0;

              return GestureDetector(
                onTap:
                    (hasVoted || _isVoting)
                        ? null
                        : () async {
                          await _submitVote(
                            widget.post,
                            currentNookID!,
                            option,
                            currentUserId!,
                          );
                        },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color:
                        isSelected
                            ? Colors.blue.shade50
                            : isVotingThisOption
                            ? Colors.orange.shade50
                            : Colors.grey.shade100,
                    border: Border.all(
                      color:
                          isSelected
                              ? Colors.blue
                              : isVotingThisOption
                              ? Colors.orange
                              : Colors.grey.shade300,
                      width: (isSelected || isVotingThisOption) ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(child: Text(option)),
                      if (isVotingThisOption)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.orange,
                            ),
                          ),
                        )
                      else
                        Text("${percentage.toStringAsFixed(1)}%"),
                    ],
                  ),
                ),
              );
            }),
          ),

          if (_localPollVotes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                "${_localPollVotes.values.fold(0, (a, b) => a + b)} total votes",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _submitVote(
    SocialFeedsPostModel post,
    String nookID,
    String option,
    String userId,
  ) async {
    // Prevent multiple simultaneous votes
    if (_isVoting) return;

    setState(() {
      _isVoting = true;
      _votingOption = option;
    });

    try {
      // Optimistic update - update UI immediately
      setState(() {
        _localPollVotes[option] = (_localPollVotes[option] ?? 0) + 1;
        _localUserReactions[userId] = option;
      });

      // Use the controller to handle the vote
      await _controller.updatePollVote(post.id, option, userId);
    } catch (e) {
      // Revert optimistic update on error
      setState(() {
        _localPollVotes[option] = (_localPollVotes[option] ?? 1) - 1;
        _localUserReactions.remove(userId);
      });

      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to submit vote: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isVoting = false;
        _votingOption = null;
      });
    }
  }
}
