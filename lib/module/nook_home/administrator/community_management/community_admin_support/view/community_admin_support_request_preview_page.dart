import 'package:flutter/material.dart';

class CommunityAdminSupportRequestPreviewPage extends StatefulWidget {
  const CommunityAdminSupportRequestPreviewPage({super.key});

  @override
  State<CommunityAdminSupportRequestPreviewPage> createState() =>
      _CommunityAdminSupportRequestPreviewPageState();
}

class _CommunityAdminSupportRequestPreviewPageState
    extends State<CommunityAdminSupportRequestPreviewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin support request preview')),
      body: ListView(children: [Text("Admin support request preview")]),
    );
  }
}
