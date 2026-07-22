// SPDX-License-Identifier: Apache-2.0
//
// Copyright 2026 JASPAR
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import 'dart:async';
import 'package:flutter/material.dart';

import '../services/emergency_rpc.dart';
import '../gen/emergency_toggle.pbenum.dart';

class EmergencyDemoPage extends StatefulWidget {
  const EmergencyDemoPage({super.key});
  @override
  State<EmergencyDemoPage> createState() => _EmergencyDemoPageState();
}

class _EmergencyDemoPageState extends State<EmergencyDemoPage> {
  bool _isOn = false;
  bool _isAvailable = false;

  bool _doorsClosed = true;
  bool _windowsClosed = true;
  bool _lightsOn = false;
  bool _doorsLocked = false;
  bool _hazardOn = false;
  bool _brakeActive = false;

  // UI image
  final ImageProvider _toggleOn = const AssetImage('assets/emergency_png/toggle_on.png');
  final ImageProvider _toggleOff = const AssetImage('assets/emergency_png/toggle_off.png');

  // Toggle size
  final Rect _toggleRect = const Rect.fromLTWH(96, 229, 220, 220);

  // Stream
  StreamSubscription? _pollSub;

  @override
  void initState() {
    super.initState();
    // Executed after the context is available.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      precacheImage(_toggleOn, context);
      precacheImage(_toggleOff, context);
      _startTelemetry(interval_ms: 100);
    });
  }

  @override
  void dispose() {
    _pollSub?.cancel();
    super.dispose();
  }

  // --- Telemetry start ---
  void _startTelemetry({int interval_ms = 100}) {
    _pollSub?.cancel();
    _pollSub = EmergencyRpc.pollToggleAvailability(interval_ms: interval_ms).listen(
      (ret) {
        if (mounted) {
          setState(() => _isAvailable = ret.isAvailable);
        }
      },
      onError: (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Availability polling error: $e')));
        setState(() => _isOn = false);
        _pollSub?.cancel();
        _pollSub = null;
      },
    );
  }

  // --- Toggle state setting ---
  Future<void> _handleToggle() async {
    try {
      if (_isAvailable) {
        final newState = !_isOn;
        await EmergencyRpc.setToggleState(newState);
        setState(() {
          _isOn = newState;
          _doorsClosed = newState;
          _windowsClosed = newState;
          _lightsOn = newState;
          _doorsLocked = newState;
          _hazardOn = newState;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Server not responding: $e')));
    }
  }

  Future<void> _handleComponent(
    Future<void> Function(bool) rpcCall,
    bool currentState,
    void Function(bool) updateState,
    String label,
  ) async {
    try {
      await rpcCall(!currentState);
      setState(() => updateState(!currentState));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$label failed: $e')),
      );
    }
  }

  Widget _controlButton(String label, bool isActive, VoidCallback onPressed) {
    return SizedBox(
      width: 170,
      height: 44,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? Colors.orange : Colors.blueGrey,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  Widget _brakeButton() {
    return SizedBox(
      width: 170,
      height: 44,
      child: GestureDetector(
        onTapDown: (_) async {
          setState(() => _brakeActive = true);
          try {
            await EmergencyRpc.setBrakeState(true);
          } catch (e) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Brake failed: $e')),
            );
          }
        },
        onTapUp: (_) => _releaseBrake(),
        onTapCancel: () => _releaseBrake(),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _brakeActive ? Colors.red : Colors.blueGrey,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Brake',
            style: const TextStyle(fontSize: 13, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Future<void> _releaseBrake() async {
    setState(() => _brakeActive = false);
    try {
      await EmergencyRpc.setBrakeState(false);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image(image: _isOn && _isAvailable ? _toggleOn : _toggleOff),

          Positioned(
            left: 0,
            right: 0,
            top: 400,
            child: Center(
              child: Text(
                _isAvailable ? (_isOn ? 'ON' : 'OFF') : 'UNAVAILABLE',
                style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTapDown: (details){
                if(_toggleRect.contains(details.localPosition)) _handleToggle();
              },
            ),
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 40,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _controlButton(
                    _doorsClosed ? 'Open Doors' : 'Close Doors',
                    !_doorsClosed,
                    () => _handleComponent(
                      EmergencyRpc.setDoorState,
                      _doorsClosed,
                      (v) => _doorsClosed = v,
                      'Doors',
                    ),
                  ),
                  _controlButton(
                    _windowsClosed ? 'Open Windows' : 'Close Windows',
                    !_windowsClosed,
                    () => _handleComponent(
                      EmergencyRpc.setWindowState,
                      _windowsClosed,
                      (v) => _windowsClosed = v,
                      'Windows',
                    ),
                  ),
                  _controlButton(
                    _lightsOn ? 'Lights Off' : 'Lights On',
                    _lightsOn,
                    () => _handleComponent(
                      EmergencyRpc.setLightState,
                      _lightsOn,
                      (v) => _lightsOn = v,
                      'Lights',
                    ),
                  ),
                  _controlButton(
                    _doorsLocked ? 'Unlock Doors' : 'Lock Doors',
                    _doorsLocked,
                    () => _handleComponent(
                      EmergencyRpc.setDoorLockState,
                      _doorsLocked,
                      (v) => _doorsLocked = v,
                      'Door locks',
                    ),
                  ),
                  _controlButton(
                    _hazardOn ? 'Warnings Off' : 'Warnings On',
                    _hazardOn,
                    () => _handleComponent(
                      EmergencyRpc.setHazardState,
                      _hazardOn,
                      (v) => _hazardOn = v,
                      'Warnings',
                    ),
                  ),
                  _brakeButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
