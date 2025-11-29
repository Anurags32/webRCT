# WebRCT - Flutter WebRTC Video Calling App

## Overview

WebRCT is a Flutter application that enables peer-to-peer video calling using WebRTC technology. The app allows users to make and receive video calls through a WebSocket-based signaling server.

## Features

- Real-time video calling
- Peer-to-peer communication
- WebSocket signaling
- Local and remote video rendering
- Call management (start, hang up)

## Project Structure

```
lib/
├── main.dart                 # Application entry point
├── model/
│   ├── ice_model.dart        # ICE candidate data model
│   └── sdp_model.dart        # SDP data model
├── view_model/
│   ├── call_viewmodel.dart   # WebRTC call logic and state management
│   └── signaling_sevice.dart # WebSocket signaling service
└── views/
    └── call_pages.dart       # Main UI for video calling
```

## Dependencies

- **flutter**: The Flutter framework
- **provider**: State management solution
- **web_socket_channel**: WebSocket communication
- **flutter_webrtc**: WebRTC implementation for Flutter

## Architecture

### MVVM Pattern

The app follows the Model-View-ViewModel (MVVM) architectural pattern:

- **Models**: Represent data structures (IceModel, SdpModel)
- **ViewModels**: Handle business logic and state (CallViewModel, SignalingService)
- **Views**: UI components (CallPages)

### Key Components

#### CallViewModel

Manages the WebRTC peer connection, media streams, and call state. Key responsibilities:

- Initialize WebRTC peer connection
- Handle local and remote media streams
- Manage call lifecycle (start, answer, hang up)
- Coordinate with signaling service

#### SignalingService

Handles WebSocket communication for signaling. Manages:

- Connection to signaling server
- Sending/receiving offers, answers, and ICE candidates
- Message parsing and routing

#### Models

- **IceModel**: Represents ICE candidates with candidate string, SDP mid, and M-line index
- **SdpModel**: Represents SDP messages with type and SDP string, includes JSON serialization

#### Views

- **CallPages**: Main UI screen with:
  - Signaling server URL input
  - Local and remote video views
  - Call control buttons
  - Call status display

## Setup and Installation

1. Ensure Flutter SDK is installed (>=3.0.0 <4.0.0)
2. Clone the repository
3. Run `flutter pub get` to install dependencies
4. Set up a WebSocket signaling server (default: ws://localhost:8080)
5. Run the app: `flutter run`

## Usage

1. Launch the app
2. Enter the signaling server URL (if different from default)
3. Tap "Start Call" to initiate a call
4. The app will attempt to connect to another peer
5. Use "Hang Up" to end the call

## WebRTC Flow

1. **Initialization**: App connects to signaling server
2. **Call Initiation**: User starts call, creates offer SDP
3. **Signaling**: Offer sent via WebSocket to remote peer
4. **Answer**: Remote peer creates and sends answer SDP
5. **ICE Exchange**: Both peers exchange ICE candidates for NAT traversal
6. **Connection**: WebRTC peer connection established
7. **Media**: Audio/video streams exchanged

## Configuration

- **STUN Server**: Uses Google's public STUN server (stun:stun.l.google.com:19302)
- **Signaling Server**: Configurable WebSocket URL
- **Media Constraints**: Audio and video enabled by default

## Platform Support

- Android
- iOS
- Web
- Desktop (Linux, macOS, Windows)

## Development Notes

- The app uses Provider for state management
- WebRTC functionality provided by flutter_webrtc package
- Signaling implemented with web_socket_channel
- Video rendering uses RTCVideoView widgets

## Future Enhancements

- Multiple peer support
- Screen sharing
- Chat functionality
- TURN server support
- Call recording
- Better error handling and UI feedback

## License

This project is private and not intended for publication.