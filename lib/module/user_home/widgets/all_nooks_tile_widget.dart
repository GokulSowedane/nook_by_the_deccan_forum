// all_nook_tile.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook/nook_model.dart';

class AllNooksTileWidget extends StatefulWidget {
  final NookModel nook;
  final String userUID;
  final Future<void> Function() onJoinPressed;
  final bool alreadyRequested;

  const AllNooksTileWidget({
    super.key,
    required this.nook,
    required this.userUID,
    required this.onJoinPressed,
    required this.alreadyRequested,
  });

  @override
  State<AllNooksTileWidget> createState() => _AllNooksTileWidgetState();
}

class _AllNooksTileWidgetState extends State<AllNooksTileWidget> {
  final isRequesting = false.obs;
  final isRequested = false.obs;

  @override
  void initState() {
    super.initState();
    isRequested.value = widget.alreadyRequested;
  }

  void handleJoin() async {
    isRequesting.value = true;
    try {
      await widget.onJoinPressed();
      isRequested.value = true;
    } catch (e) {
      // Optionally show snackbar
    } finally {
      isRequesting.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: Column(
          children: [
            Row(
              children: [
                // Avatar and Name
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[200],
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: widget.nook.nookProfileImage,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        placeholder:
                            (context, url) => const SizedBox(
                              width: 30,
                              height: 30,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                        errorWidget:
                            (context, url, error) =>
                                const Icon(Icons.error, size: 30),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.nook.nookName,
                        style: const TextStyle(fontSize: 20),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      Text(
                        '${widget.nook.users.length.toString()} user(s)',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10.0, bottom: 10),
              child: Obx(() {
                if (isRequesting.value) {
                  return const SizedBox(
                    width: 30,
                    height: 30,
                    child: Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                }

                return ElevatedButton(
                  style: isRequested.value ? null : elevatedButtonstyle,
                  onPressed: isRequested.value ? null : handleJoin,
                  child: Text(isRequested.value ? 'Requested' : 'Join'),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
