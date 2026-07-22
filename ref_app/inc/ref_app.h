/*
 * SPDX-License-Identifier: Apache-2.0
 *
 * Copyright 2026 JASPAR
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#ifndef REF_APP_H
#define REF_APP_H

#include <grpcpp/grpcpp.h>

// gRPC generated
#include "emergency_toggle.grpc.pb.h"
#include "emergency_availability.grpc.pb.h"

// Yoriito Vehicle API (Signal API)
#include "result.h"
#include "yoriito/signal/body/lights/Lights.h"
#include "yoriito/signal/body/horn/Horn.h"
#include "yoriito/signal/cabin/door/Door.h"

/**
 * @file ref_app.h
 * @brief gRPC service for toggle state control.
 * @deprecated -
 * @version -
 */

// ──────────────────────────────────────────────
// EmergencyService: Set for state
// ──────────────────────────────────────────────

/**
 * @ingroup State
 * @class EmergencyServiceImpl
 * @brief Implements `emergency::EmergencyService::Service`.
 * @deprecated -
 * @version -
 */
class EmergencyServiceImpl final : public emergency::EmergencyService::Service {
public:
    grpc::Status SetToggleState(grpc::ServerContext* context,
                            const emergency::ToggleRequest* req,
                            emergency::ToggleResponse* _) override;

    grpc::Status SetDoorState(grpc::ServerContext* context,
                            const emergency::ToggleRequest* req,
                            emergency::ToggleResponse* _) override;

    grpc::Status SetWindowState(grpc::ServerContext* context,
                            const emergency::ToggleRequest* req,
                            emergency::ToggleResponse* _) override;

    grpc::Status SetLightState(grpc::ServerContext* context,
                            const emergency::ToggleRequest* req,
                            emergency::ToggleResponse* _) override;

    grpc::Status SetDoorLockState(grpc::ServerContext* context,
                            const emergency::ToggleRequest* req,
                            emergency::ToggleResponse* _) override;

    grpc::Status SetHazardState(grpc::ServerContext* context,
                            const emergency::ToggleRequest* req,
                            emergency::ToggleResponse* _) override;

    grpc::Status SetBrakeState(grpc::ServerContext* context,
                            const emergency::ToggleRequest* req,
                            emergency::ToggleResponse* _) override;

private:
    bool ShouldContinue(yoriito::Result<void>& result, grpc::Status& status);
    grpc::Status SetLightSignals(bool state);
    grpc::Status SetHornSignals(bool state);
    grpc::Status SetDoorSignals(bool state);
    grpc::Status SetWindowSignals(bool state);
    grpc::Status SetDoorLockSignals(bool state);
};

// ────────────────────────────────────────────────
// EmergencyTelemetry: Poll for Toggle Availability
// ────────────────────────────────────────────────

/**
 * @ingroup Telemetry
 * @class EmergencyTelemetryImpl
 * @brief Implements `emergency::EmergencyTelemetry::Service`.
 * @deprecated -
 * @version -
 */
class EmergencyTelemetryImpl final : public emergency::EmergencyTelemetry::Service {
public:
    /**
    * @ingroup Subscribe
    * @fn grpc::Status
    * WiperTelemetryImpl::PollToggleAvailability(grpc::ServerContext*, const
    * emergency::PollOptions*, ::grpc::ServerWriter<emergency::ToggleAvailability>*)
    * @brief Streams toggle availability at a fixed interval.
    * @deprecated -
    * @pre DataBroker is reachable.
    * @param context Server context; cancel to stop.
    * @param opt Options. If `interval_ms <= 0`, a default is used. Very large values
    * are clamped.
    * @param writer Server writer for `emergency::ToggleAvailability`.
    * @retval Status::OK Stream closed normally.
    * @retval Status(StatusCode::UNAVAILABLE) Initial read/write failed.
    */
    grpc::Status PollToggleAvailability(
        grpc::ServerContext* context, const emergency::PollOptions* opt,
        ::grpc::ServerWriter<emergency::ToggleAvailability>* writer) override;
};

#endif  // REF_APP_H
