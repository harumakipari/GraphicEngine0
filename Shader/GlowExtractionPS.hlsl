// Bloomの抽出・ぼかし・合成に使用するポストエフェクトシェーダー。
#include "Bloom.hlsli"
#include "Sampler.hlsli"

// 明るいところを取り出す
Texture2D hdrColorBufferTexture : register(t0);
float4 main(float4 position : SV_POSITION, float2 texcoord : TEXCOORD) : SV_TARGET
{
    float4 sampledColor = hdrColorBufferTexture.Sample(samplerStates[POINT], texcoord);
    return float4(step(bloomExtractionThreshold /*明るいところの基準値*/, max(sampledColor.r, max(sampledColor.g, sampledColor.b))) * sampledColor.rgb, sampledColor.a);
}
