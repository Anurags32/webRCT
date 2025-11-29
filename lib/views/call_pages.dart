import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:web_rct/view_model/call_viewmodel.dart';

class CallPages extends StatefulWidget {
  const CallPages({super.key});

  @override
  State<CallPages> createState() => _CallPagesState();
}

class _CallPagesState extends State<CallPages> {
  final TextEditingController _urlController = TextEditingController(text: 'ws://localhost:8080');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeSignaling();
    });
  }

  Future<void> _initializeSignaling() async {
    final viewModel = Provider.of<CallViewModel>(context, listen: false);
    await viewModel.initialize(_urlController.text);
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WebRTC Call'),
      ),
      body: Consumer<CallViewModel>(
        builder: (context, viewModel, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _urlController,
                  decoration: const InputDecoration(
                    labelText: 'Signaling Server URL',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                  
                    _initializeSignaling();
                  },
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                          ),
                          child: RTCVideoView(viewModel.localRenderer),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                          ),
                          child: RTCVideoView(viewModel.remoteRenderer),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (!viewModel.isInCall)
                      ElevatedButton(
                        onPressed: () async {
                          await viewModel.startCall();
                        },
                        child: const Text('Start Call'),
                      )
                    else
                      ElevatedButton(
                        onPressed: () {
                          viewModel.hangUp();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text('Hang Up'),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  viewModel.isInCall ? 'In Call' : 'Not in Call',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: viewModel.isInCall ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
