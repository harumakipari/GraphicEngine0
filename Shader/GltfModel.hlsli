// glTFモデルの描画、シャドウ、マテリアル表現に使用するシェーダー。
struct VS_IN
{
    float4 position : POSITION;
    float4 normal : NORMAL;
    float4 tangent : TANGENT;
    float2 texcoord : TEXCOORD;
    uint4 joints[2] : JOINTS;
    float4 weights[2] : WEIGHTS;
};

struct BATCH_VS_IN
{
    float4 position : POSITION;
    float4 normal : NORMAL;
    float4 tangent : TANGENT;
    float2 texcoord : TEXCOORD;

};

struct MORPH_VS_IN
{
    float4 position : POSITION;
    float4 normal : NORMAL;
    float4 tangent : TANGENT;
    float2 texcoord : TEXCOORD;
    uint4 joints[2] : JOINTS;
    float4 weights[2] : WEIGHTS;
    float4 morphPosition[4] : MORPH_POSITION;
    float4 morphNormal[4] : MORPH_NORMAL;
};

struct INSTANCE_VS_IN
{
    float4 position : POSITION;
    float4 normal : NORMAL;
    float4 tangent : TANGENT;
    float2 texcoord : TEXCOORD;
    row_major float4x4 instance_matrix : INSTANCE_MATRIX;

    float4 instanceColor : INSTANCE_COLOR;
    float4 instancePlusParameter : INSTANCE_PLUSPARAMETER;
};

struct VS_OUT
{
    float4 position : SV_POSITION;
    float4 wPosition : POSITION;
    float4 wNormal : NORMAL;
    float4 wTangent : TANGENT;
    float2 texcoord : TEXCOORD;
    float3 localPosition : LOCAL_POSITION;

    float4 currentClipPosition : CURRENT_POSITION;
    float4 previousClipPosition : PREVIOUS_POSITION;
};

struct INSTANCE_VS_OUT
{
    float4 position : SV_POSITION;
    float4 wPosition : POSITION;
    float4 wNormal : NORMAL;
    float4 wTangent : TANGENT;
    float2 texcoord : TEXCOORD;
    float4 instanceColor : INSTANCE_COLOR;
    float4 instancePlusParameter : INSTANCE_PLUSPARAMETER;

    float4 currentClipPosition : CURRENT_POSITION;
    float4 previousClipPosition : PREVIOUS_POSITION;
};

cbuffer PRIMITIVE_CONSTANT_BUFFER : register(b0)
{
    row_major float4x4 world;
    row_major float4x4 previousWorld;

    int material;
    bool hasTangent;
    int skin;
    int materialType;
    
    row_major float4x4 inverseTransposeWorld;
}

struct ModelEffectParameter
{
    float4 edgeColor;
    float4 innerColor;

    float edgeWidth;
    float edgePower;
    float fresnelPower;
    float trailBlend;

    float noiseScale;
    float noiseSpeed;

};

cbuffer PLUS_ALPHA_CONSTANT_BUFFER : register(b5)
{
    float4 cpuColor; // 色をCPU側で指定する用　（ダメージ当たったときとか）

    float modelHueShift; // 色相調整
    float modelSaturation; // 彩度調整
    float modelBrightness; // 明度調整
    float modelDissolve; // ディゾルブ用

    float4 morphWeights;

    float modelContrast; //コントラスト調整
    float emissionPower; // 自己発光の強さ
    float flashValue; //　白くフラッシュする値
    int objectType; // オブジェクトの種類 0:通常 1:プレイヤーとか

    ModelEffectParameter modelEffectParameter;

    float chargePower; // 敵の角などを光らせる値
    float deathVisualFade;
    float3 deathDeadEmissiveColor;

}

#include "Constants.hlsli"
#include "ViewConstants.hlsli"
#include "ModelType.hlsli"

struct TextureInfo
{
    int index;
    int texcoord;
};

struct NormalTextureInfo
{
    int index;
    int texcoord;
    float scale;
};

struct OcclusionTextureInfo
{
    int index;
    int texcoord;
    float strength;
};

struct PbrMetallicRoughness
{
    float4 baseColorFactor;
    TextureInfo basecolorTexture;
    float metallicFactor;
    float roughnessFactor;
    TextureInfo metallicRoughnessTexture;
};

struct MaterialConstants
{
    float3 emissiveFactor; // length 3. default [0, 0, 0]
    int alphaMode; // "OPAQUE" : 0, "MASK" : 1, "BLEND" : 2 
    float alphaCutoff; // default 0.5
    bool doubleSided; // default false;
    
    PbrMetallicRoughness pbrMetallicRoughness;
    
    NormalTextureInfo normalTexture;
    OcclusionTextureInfo occlusionTexture;
    TextureInfo emissiveTexture;

    float3 rimColor;
    float rimPower;
};

StructuredBuffer<MaterialConstants> materials : register(t0);

//PRIMITIVE_JOINT_CONSTANTS定数バッファを定義
static const uint PRIMITIVE_MAX_JOINTS = 512;
cbuffer PRIMITIVE_JOINT_CONSTANTS : register(b2)
{
    row_major float4x4 jointMatrices[PRIMITIVE_MAX_JOINTS];
}


// MULTIPLE_RENDER_TARGETS
struct PS_OUT
{
    float4 normal : SV_TARGET1;
    float4 color : SV_TARGET3;
    float4 position : SV_TARGET4; // world position
};

#include "GBuffer.hlsli"

