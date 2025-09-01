import 'dart:typed_data';

import 'package:baanana_imagen/services/baanana_service.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _promptTextController = TextEditingController();
  Uint8List? _result;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _promptTextController.text =
        'Generate an image of the Eiffel Tower with fireworks in the background.';
  }

  @override
  Widget build(BuildContext context) {
    final scWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(title: Text('Baaanana Imagen')),
      body: ListView(
        children: [
          // text input
          TextFormField(
            controller: _promptTextController,
            decoration: InputDecoration(
              hint: Text('Prompt...'),
              suffixIcon: IconButton(
                onPressed: () => generateImage(
                  context: context,
                  prompt: _promptTextController.text.trim(),
                ),
                icon: Icon(Icons.send),
              ),
            ),
            enabled: !_loading,
            maxLines: 2,
          ),

          // image result
          (_loading)
              ? SizedBox(
                  width: scWidth,
                  height: scWidth,
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.white,
                    child: Container(color: Colors.grey.shade100),
                  ),
                )
              : (_result != null)
              ? Image.memory(_result!)
              : SizedBox(),
        ],
      ),
    );
  }

  Future<void> generateImage({
    required BuildContext context,
    required String prompt,
  }) async {
    if (prompt.isNotEmpty) {
      setState(() {
        _loading = true;
      });

      try {
        _result = await BaananaService().generateImage(prompt: prompt);
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
        _result = null;
      } finally {
        setState(() {
          _loading = false;
        });
      }
    }
  }
}
