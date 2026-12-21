// 複数シェーダーで共有する定数、構造体、補助関数を定義するインクルード。
struct VS_OUT
{
    float4 position : SV_POSITION;
    float4 color : COLOR;
};

cbuffer CbMesh : register(b0)
{
    row_major float4x4 worldViewProjection;
    float4 color;
};
