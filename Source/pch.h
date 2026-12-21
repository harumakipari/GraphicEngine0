// pch の機能を定義するヘッダーファイル。
#pragma once

#include <vector>
#include <string>
#include <unordered_map>
#include <memory>
#include <algorithm>
#include <functional>
#include <array>

#include <PxPhysicsAPI.h>

#include <Windows.h>
#include <d3d11.h>
#include <wrl/client.h> // Microsoft::WRL::ComPtr
#include <DirectXMath.h>

#include "Engine/Utility/Win32Utils.h"


#include "Engine/Debug/Logger.h"
#include "Engine/Debug/ScopedTimer.h"
