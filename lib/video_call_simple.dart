import 'dart:async';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

const appId = "be2d103dc0634872b3d671031c82dd91";
const token =
    "007eJxTYOAqvvi58ELUnmu+l5y4whdne7O7BGW+/KuqHVuYYndOS1uBISnVKMXQwDgl2cDM2MTC3CjJOMXMHChgmGxhlJJiaSi67WpGQyAjw9ITixgZGSAQxGdlyEjNyclnYAAAE8wewg==";
const channel = "hello";

class VideoCallSimple extends StatefulWidget {
  final bool autoJoin;
  final bool isDoctor;
  final String? consultationId;
  
  const VideoCallSimple({
    super.key,
    this.autoJoin = false,
    this.isDoctor = false,
    this.consultationId,
  });

  @override
  State<VideoCallSimple> createState() => _VideoCallSimpleState();
}

class _VideoCallSimpleState extends State<VideoCallSimple> {
  int? _remoteUid;
  bool _localUserJoined = false;
  bool _callStarted = false;
  ClientRoleType _userRole = ClientRoleType.clientRoleBroadcaster;
  bool _isHost = true; // Track if user is host or participant
  bool _isMuted = false;
  bool _isVideoDisabled = false;
  late RtcEngine _engine;

  @override
  void initState() {
    super.initState();
    
    // Auto-join if coming from consultation booking
    if (widget.autoJoin) {
      setState(() {
        _userRole = ClientRoleType.clientRoleBroadcaster;
        _isHost = widget.isDoctor;
      });
      
      // Auto-initialize Agora after a short delay to ensure UI is ready
      WidgetsBinding.instance.addPostFrameCallback((_) {
        initAgora();
      });
    }
  }

  Future<void> initAgora() async {
    // retrieve permissions
    await [Permission.microphone, Permission.camera].request();

    //create the engine
    _engine = createAgoraRtcEngine();
    await _engine.initialize(
      const RtcEngineContext(
        appId: appId,
        channelProfile: ChannelProfileType.channelProfileLiveBroadcasting,
      ),
    );

    _engine.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          debugPrint("local user ${connection.localUid} joined");
          setState(() {
            _localUserJoined = true;
            _callStarted = true;
          });
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          debugPrint("remote user $remoteUid joined");
          setState(() {
            _remoteUid = remoteUid;
          });
        },
        onUserOffline:
            (
              RtcConnection connection,
              int remoteUid,
              UserOfflineReasonType reason,
            ) {
              debugPrint("remote user $remoteUid left channel");
              setState(() {
                _remoteUid = null;
              });
            },
        onTokenPrivilegeWillExpire: (RtcConnection connection, String token) {
          debugPrint(
            '[onTokenPrivilegeWillExpire] connection: ${connection.toJson()}, token: $token',
          );
        },
      ),
    );

    await _engine.setClientRole(role: _userRole);
    await _engine.enableVideo();
    await _engine.enableAudio();

    // Both hosts and participants can start preview since both are broadcasters
    await _engine.startPreview();

    await _engine.joinChannel(
      token: token,
      channelId: channel,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  @override
  void dispose() {
    super.dispose();
    if (_callStarted) {
      _dispose();
    }
  }

  Future<void> _dispose() async {
    if (_callStarted) {
      await _engine.leaveChannel();
      await _engine.release();
    }
  }

  // Create UI with role selection or video call
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agora Video Call')),
      body: _callStarted 
          ? _buildVideoCallUI() 
          : widget.autoJoin 
              ? _buildConnectingUI() 
              : _buildRoleSelectionUI(),
    );
  }

  // Connecting UI for auto-join
  Widget _buildConnectingUI() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              strokeWidth: 3,
            ),
            const SizedBox(height: 24),
            Text(
              'Connecting to consultation...',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              widget.isDoctor ? 'Joining as Doctor' : 'Joining as Patient',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Role selection UI
  Widget _buildRoleSelectionUI() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Choose your role to join the call',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // Host option
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(
                  Icons.person_pin,
                  size: 40,
                  color: Colors.blue,
                ),
                title: const Text(
                  'Join as Practitioner',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Start and control the meeting'),
                onTap: () {
                  setState(() {
                    _userRole = ClientRoleType.clientRoleBroadcaster;
                    _isHost = true;
                  });
                  initAgora();
                },
              ),
            ),

            const SizedBox(height: 16),

            // Participant option
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(
                  Icons.videocam,
                  size: 40,
                  color: Colors.green,
                ),
                title: const Text(
                  'Join as User',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Join with video and audio'),
                onTap: () {
                  setState(() {
                    _userRole = ClientRoleType
                        .clientRoleBroadcaster; // Both can broadcast
                    _isHost = false;
                  });
                  initAgora();
                },
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Note: Both hosts and participants can\nshare video and audio in the call',
              style: TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Video call UI
  Widget _buildVideoCallUI() {
    return Stack(
      children: [
        Center(child: _remoteVideo()),
        // Show local video for both hosts and participants
        Align(
          alignment: Alignment.topLeft,
          child: Container(
            margin: const EdgeInsets.all(16),
            width: 100,
            height: 150,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: _localUserJoined
                  ? Stack(
                      children: [
                        if (!_isVideoDisabled)
                          AgoraVideoView(
                            controller: VideoViewController(
                              rtcEngine: _engine,
                              canvas: const VideoCanvas(uid: 0),
                            ),
                          )
                        else
                          Container(
                            color: Colors.black,
                            child: const Center(
                              child: Icon(
                                Icons.videocam_off,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ),
                        if (_isMuted)
                          const Positioned(
                            bottom: 4,
                            right: 4,
                            child: Icon(
                              Icons.mic_off,
                              color: Colors.red,
                              size: 16,
                            ),
                          ),
                      ],
                    )
                  : const Center(child: CircularProgressIndicator()),
            ),
          ),
        ),

        // Role indicator
        Positioned(
          top: 16,
          right: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _isHost ? Colors.blue : Colors.green,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              widget.autoJoin 
                  ? (_isHost ? 'DOCTOR' : 'PATIENT')
                  : (_isHost ? 'HOST' : 'PARTICIPANT'),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),

        // Control buttons
        Positioned(
          bottom: 40,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Mute/Unmute button
              FloatingActionButton(
                onPressed: () async {
                  setState(() {
                    _isMuted = !_isMuted;
                  });
                  await _engine.muteLocalAudioStream(_isMuted);
                },
                backgroundColor: _isMuted ? Colors.red : Colors.white,
                child: Icon(
                  _isMuted ? Icons.mic_off : Icons.mic,
                  color: _isMuted ? Colors.white : Colors.black,
                ),
              ),

              // Video on/off button
              FloatingActionButton(
                onPressed: () async {
                  setState(() {
                    _isVideoDisabled = !_isVideoDisabled;
                  });
                  await _engine.muteLocalVideoStream(_isVideoDisabled);
                },
                backgroundColor: _isVideoDisabled ? Colors.red : Colors.white,
                child: Icon(
                  _isVideoDisabled ? Icons.videocam_off : Icons.videocam,
                  color: _isVideoDisabled ? Colors.white : Colors.black,
                ),
              ),

              // Leave button
              FloatingActionButton(
                onPressed: () async {
                  await _dispose();
                  setState(() {
                    _callStarted = false;
                    _localUserJoined = false;
                    _remoteUid = null;
                    _isMuted = false;
                    _isVideoDisabled = false;
                  });
                },
                backgroundColor: Colors.red,
                child: const Icon(Icons.call_end, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Display remote user's video
  Widget _remoteVideo() {
    if (_remoteUid != null) {
      return AgoraVideoView(
        controller: VideoViewController.remote(
          rtcEngine: _engine,
          canvas: VideoCanvas(uid: _remoteUid),
          connection: const RtcConnection(channelId: channel),
        ),
      );
    } else {
      return Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _userRole == ClientRoleType.clientRoleBroadcaster
                  ? Icons.people_outline
                  : Icons.videocam_off,
              size: 80,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              _isHost
                  ? 'Waiting for participants to join...\nYour video is live!'
                  : 'Waiting for others to join...\nYou are connected!',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }
  }
}
