#pragma once
#include "custom-types/macros.hpp"
#include "UnityEngine/MonoBehaviour.hpp"

DECLARE_CLASS_CODEGEN(Nya, TaskRunner, UnityEngine::MonoBehaviour) {
    DECLARE_INSTANCE_METHOD(void, FixedUpdate);
};