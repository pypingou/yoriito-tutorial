//
//  Generated code. Do not modify.
//  source: emergency_toggle.proto
//
// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'emergency_toggle.pb.dart' as $1;

export 'emergency_toggle.pb.dart';

@$pb.GrpcServiceName('emergency.EmergencyService')
class EmergencyServiceClient extends $grpc.Client {
  static final _$setToggleState = $grpc.ClientMethod<$1.ToggleRequest, $1.ToggleResponse>(
      '/emergency.EmergencyService/SetToggleState',
      ($1.ToggleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ToggleResponse.fromBuffer(value));

  static final _$setDoorState = $grpc.ClientMethod<$1.ToggleRequest, $1.ToggleResponse>(
      '/emergency.EmergencyService/SetDoorState',
      ($1.ToggleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ToggleResponse.fromBuffer(value));

  static final _$setWindowState = $grpc.ClientMethod<$1.ToggleRequest, $1.ToggleResponse>(
      '/emergency.EmergencyService/SetWindowState',
      ($1.ToggleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ToggleResponse.fromBuffer(value));

  static final _$setLightState = $grpc.ClientMethod<$1.ToggleRequest, $1.ToggleResponse>(
      '/emergency.EmergencyService/SetLightState',
      ($1.ToggleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ToggleResponse.fromBuffer(value));

  static final _$setDoorLockState = $grpc.ClientMethod<$1.ToggleRequest, $1.ToggleResponse>(
      '/emergency.EmergencyService/SetDoorLockState',
      ($1.ToggleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ToggleResponse.fromBuffer(value));

  static final _$setHazardState = $grpc.ClientMethod<$1.ToggleRequest, $1.ToggleResponse>(
      '/emergency.EmergencyService/SetHazardState',
      ($1.ToggleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ToggleResponse.fromBuffer(value));

  static final _$setBrakeState = $grpc.ClientMethod<$1.ToggleRequest, $1.ToggleResponse>(
      '/emergency.EmergencyService/SetBrakeState',
      ($1.ToggleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ToggleResponse.fromBuffer(value));

  EmergencyServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$1.ToggleResponse> setToggleState($1.ToggleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$setToggleState, request, options: options);
  }

  $grpc.ResponseFuture<$1.ToggleResponse> setDoorState($1.ToggleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$setDoorState, request, options: options);
  }

  $grpc.ResponseFuture<$1.ToggleResponse> setWindowState($1.ToggleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$setWindowState, request, options: options);
  }

  $grpc.ResponseFuture<$1.ToggleResponse> setLightState($1.ToggleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$setLightState, request, options: options);
  }

  $grpc.ResponseFuture<$1.ToggleResponse> setDoorLockState($1.ToggleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$setDoorLockState, request, options: options);
  }

  $grpc.ResponseFuture<$1.ToggleResponse> setHazardState($1.ToggleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$setHazardState, request, options: options);
  }

  $grpc.ResponseFuture<$1.ToggleResponse> setBrakeState($1.ToggleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$setBrakeState, request, options: options);
  }
}

@$pb.GrpcServiceName('emergency.EmergencyService')
abstract class EmergencyServiceBase extends $grpc.Service {
  $core.String get $name => 'emergency.EmergencyService';

  EmergencyServiceBase() {
    $addMethod($grpc.ServiceMethod<$1.ToggleRequest, $1.ToggleResponse>(
        'SetToggleState',
        setToggleState_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ToggleRequest.fromBuffer(value),
        ($1.ToggleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ToggleRequest, $1.ToggleResponse>(
        'SetDoorState',
        setDoorState_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ToggleRequest.fromBuffer(value),
        ($1.ToggleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ToggleRequest, $1.ToggleResponse>(
        'SetWindowState',
        setWindowState_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ToggleRequest.fromBuffer(value),
        ($1.ToggleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ToggleRequest, $1.ToggleResponse>(
        'SetLightState',
        setLightState_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ToggleRequest.fromBuffer(value),
        ($1.ToggleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ToggleRequest, $1.ToggleResponse>(
        'SetDoorLockState',
        setDoorLockState_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ToggleRequest.fromBuffer(value),
        ($1.ToggleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ToggleRequest, $1.ToggleResponse>(
        'SetHazardState',
        setHazardState_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ToggleRequest.fromBuffer(value),
        ($1.ToggleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ToggleRequest, $1.ToggleResponse>(
        'SetBrakeState',
        setBrakeState_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ToggleRequest.fromBuffer(value),
        ($1.ToggleResponse value) => value.writeToBuffer()));
  }

  $async.Future<$1.ToggleResponse> setToggleState_Pre($grpc.ServiceCall $call, $async.Future<$1.ToggleRequest> $request) async {
    return setToggleState($call, await $request);
  }
  $async.Future<$1.ToggleResponse> setDoorState_Pre($grpc.ServiceCall $call, $async.Future<$1.ToggleRequest> $request) async {
    return setDoorState($call, await $request);
  }
  $async.Future<$1.ToggleResponse> setWindowState_Pre($grpc.ServiceCall $call, $async.Future<$1.ToggleRequest> $request) async {
    return setWindowState($call, await $request);
  }
  $async.Future<$1.ToggleResponse> setLightState_Pre($grpc.ServiceCall $call, $async.Future<$1.ToggleRequest> $request) async {
    return setLightState($call, await $request);
  }
  $async.Future<$1.ToggleResponse> setDoorLockState_Pre($grpc.ServiceCall $call, $async.Future<$1.ToggleRequest> $request) async {
    return setDoorLockState($call, await $request);
  }
  $async.Future<$1.ToggleResponse> setHazardState_Pre($grpc.ServiceCall $call, $async.Future<$1.ToggleRequest> $request) async {
    return setHazardState($call, await $request);
  }
  $async.Future<$1.ToggleResponse> setBrakeState_Pre($grpc.ServiceCall $call, $async.Future<$1.ToggleRequest> $request) async {
    return setBrakeState($call, await $request);
  }

  $async.Future<$1.ToggleResponse> setToggleState($grpc.ServiceCall call, $1.ToggleRequest request);
  $async.Future<$1.ToggleResponse> setDoorState($grpc.ServiceCall call, $1.ToggleRequest request);
  $async.Future<$1.ToggleResponse> setWindowState($grpc.ServiceCall call, $1.ToggleRequest request);
  $async.Future<$1.ToggleResponse> setLightState($grpc.ServiceCall call, $1.ToggleRequest request);
  $async.Future<$1.ToggleResponse> setDoorLockState($grpc.ServiceCall call, $1.ToggleRequest request);
  $async.Future<$1.ToggleResponse> setHazardState($grpc.ServiceCall call, $1.ToggleRequest request);
  $async.Future<$1.ToggleResponse> setBrakeState($grpc.ServiceCall call, $1.ToggleRequest request);
}
