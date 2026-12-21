// カメラの切替・追従・演出制御を担当するクラスの宣言。
#pragma once

#include <DirectXMath.h>

struct ViewConstants
{
    DirectX::XMFLOAT4X4 viewProjection;
    DirectX::XMFLOAT4 cameraPosition;
    DirectX::XMFLOAT4X4 view;
    DirectX::XMFLOAT4X4 projection;
    DirectX::XMFLOAT4X4 invProjection;
    DirectX::XMFLOAT4X4 invViewProjection;
    DirectX::XMFLOAT4X4 invView;
    DirectX::XMFLOAT4  cameraClipDistance;
    DirectX::XMFLOAT4X4 previousViewProjection;
    DirectX::XMFLOAT4X4 lightViewProjection;
};


