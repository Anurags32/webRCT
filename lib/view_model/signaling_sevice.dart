import 'dart:convert';
import 'package:web_rct/model/sdp_model.dart';
import 'package:web_rct/model/ice_model.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class SignalingService {
  WebSocketChannel? _channel;
  final String serverUrl;
  Function(SdpModel)? onOffer;
  Function(SdpModel)? onAnswer;
  Function(IceModel)? onIceCandidate;
  Function()? onConnected;
  Function()? onDisconnected;

  SignalingService(this.serverUrl);

  void connect() {
    _channel = WebSocketChannel.connect(Uri.parse(serverUrl));
    _channel!.stream.listen((message) {
      _handleMessage(message);
    }, onDone: () {
      onDisconnected?.call();
    });
    onConnected?.call();
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }

  void sendOffer(SdpModel offer) {
    _sendMessage({'type': 'offer', 'data': offer.toJson()});
  }

  void sendAnswer(SdpModel answer) {
    _sendMessage({'type': 'answer', 'data': answer.toJson()});
  }

  void sendIceCandidate(IceModel candidate) {
    _sendMessage({'type': 'ice', 'data': {
      'candidate': candidate.condidate,
      'sdpMid': candidate.sdpMid,
      'sdpMLineIndex': candidate.sdpMLineIndex,
    }});
  }

  void _sendMessage(Map<String, dynamic> message) {
    if (_channel != null) {
      _channel!.sink.add(jsonEncode(message));
    }
  }

  void _handleMessage(String message) {
    final data = jsonDecode(message);
    final type = data['type'];
    final payload = data['data'];

    switch (type) {
      case 'offer':
        onOffer?.call(SdpModel.fromJson(payload));
        break;
      case 'answer':
        onAnswer?.call(SdpModel.fromJson(payload));
        break;
      case 'ice':
        onIceCandidate?.call(IceModel(
          condidate: payload['candidate'],
          sdpMid: payload['sdpMid'],
          sdpMLineIndex: payload['sdpMLineIndex'],
        ));
        break;
    }
  }
}
