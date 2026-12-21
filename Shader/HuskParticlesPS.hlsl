// ボス撃破時の粒子化演出に使用するGPUパーティクル用シェーダー。
#include "HuskParticles.hlsli"
Texture2D texture_map : register(t0);

float4 main(GS_OUT pin) : SV_TARGET
{
    return pin.color;
}