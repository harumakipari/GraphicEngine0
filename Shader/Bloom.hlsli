// Bloomの抽出・ぼかし・合成に使用するポストエフェクトシェーダー。
cbuffer BLOOM_CONSTANT_BUFFER : register(b8)
{
    float bloomExtractionThreshold;
    float bloomIntensity;
    float2 something;
};