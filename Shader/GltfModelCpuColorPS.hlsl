// glTFモデルの描画、シャドウ、マテリアル表現に使用するシェーダー。
#include "GltfModel.hlsli"

float4 main(VS_OUT pin) : SV_TARGET0
{
    return cpuColor; //デバック用で色指定
}