// GPUパーティクルの生成、更新、ソート、描画に使用するシェーダー。
#include "ComputeParticle.hlsli"

GS_IN main(uint vertexId : SV_VertexID)
{
	//頂点番号を送るだけ
    GS_IN vout;
    vout.vertexId = vertexId;
	return vout;
}