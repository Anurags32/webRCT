import 'package:flutter/material.dart';
import 'package:web_rct/model/sdp_model.dart';
import 'package:web_rct/model/ice_model.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:web_rct/view_model/signaling_sevice.dart';

class CallViewModel extends ChangeNotifier {
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  MediaStream? _remoteStream;
  final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
  SignalingService? _signalingService;
  bool _isInCall = false;

  RTCVideoRenderer get localRenderer => _localRenderer;
  RTCVideoRenderer get remoteRenderer => _remoteRenderer;
  bool get isInCall => _isInCall;

  CallViewModel() {
    _initRenderers();
  }

  void _initRenderers() async {
    await _localRenderer.initialize();
    await _remoteRenderer.initialize();
  }

  Future<void> initialize(String signalingUrl) async {
    _signalingService = SignalingService(signalingUrl);
    _signalingService!.onOffer = _handleOffer;
    _signalingService!.onAnswer = _handleAnswer;
    _signalingService!.onIceCandidate = _handleIceCandidate;
    _signalingService!.connect();
  }

  Future<void> startCall() async {
    _peerConnection = await createPeerConnection({
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ]
    });

    _localStream = await navigator.mediaDevices.getUserMedia({
      'audio': true,
      'video': true,
    });

    _localRenderer.srcObject = _localStream;
    _localStream!.getTracks().forEach((track) {
      _peerConnection!.addTrack(track, _localStream!);
    });

    _peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
      _signalingService!.sendIceCandidate(IceModel(
        condidate: candidate.candidate!,
        sdpMid: candidate.sdpMid,
        sdpMLineIndex: candidate.sdpMLineIndex,
      ));
    };

    _peerConnection!.onTrack = (RTCTrackEvent event) {
      if (event.track.kind == 'video') {
        _remoteRenderer.srcObject = event.streams[0];
      }
    };

    RTCSessionDescription offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);
    _signalingService!.sendOffer(SdpModel(type: offer.type!, sdp: offer.sdp!));
    _isInCall = true;
    notifyListeners();
  }

  void _handleOffer(SdpModel offer) async {
    _peerConnection = await createPeerConnection({
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ]
    });

    _localStream = await navigator.mediaDevices.getUserMedia({
      'audio': true,
      'video': true,
    });

    _localRenderer.srcObject = _localStream;
    _localStream!.getTracks().forEach((track) {
      _peerConnection!.addTrack(track, _localStream!);
    });

    _peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
      _signalingService!.sendIceCandidate(IceModel(
        condidate: candidate.candidate!,
        sdpMid: candidate.sdpMid,
        sdpMLineIndex: candidate.sdpMLineIndex,
      ));
    };

    _peerConnection!.onTrack = (RTCTrackEvent event) {
      if (event.track.kind == 'video') {
        _remoteRenderer.srcObject = event.streams[0];
      }
    };

    await _peerConnection!.setRemoteDescription(
        RTCSessionDescription(offer.sdp, offer.type));
    RTCSessionDescription answer = await _peerConnection!.createAnswer();
    await _peerConnection!.setLocalDescription(answer);
    _signalingService!.sendAnswer(SdpModel(type: answer.type!, sdp: answer.sdp!));
    _isInCall = true;
    notifyListeners();
  }

  void _handleAnswer(SdpModel answer) async {
    await _peerConnection!.setRemoteDescription(
        RTCSessionDescription(answer.sdp, answer.type));
  }

  void _handleIceCandidate(IceModel candidate) {
    _peerConnection!.addCandidate(RTCIceCandidate(
      candidate.condidate,
      candidate.sdpMid,
      candidate.sdpMLineIndex,
    ));
  }

  void hangUp() {
    _peerConnection?.close();
    _localStream?.dispose();
    _remoteStream?.dispose();
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    _signalingService?.disconnect();
    _isInCall = false;
    notifyListeners();
  }

  @override
  void dispose() {
    hangUp();
    super.dispose();
  }
}