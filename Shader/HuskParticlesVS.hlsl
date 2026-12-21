// ボス撃破時の粒子化演出に使用するGPUパーティクル用シェーダー。
#include "HuskParticles.hlsli"

VS_OUT main(uint vertex_id : SV_VERTEXID)
{
    VS_OUT vout;
    vout.vertex_id = vertex_id;
    return vout;
}