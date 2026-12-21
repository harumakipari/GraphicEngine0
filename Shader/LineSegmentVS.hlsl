// 描画用頂点データを変換するVertex Shader。
#include "ViewConstants.hlsli"

float4 main( float4 position : POSITION ) : SV_POSITION
{
    return mul(position, viewProjection);
}
