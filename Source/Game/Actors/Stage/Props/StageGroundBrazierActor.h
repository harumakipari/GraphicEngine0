// ステージ上の環境・ギミックを担当するActorの宣言。
#pragma once
#include "Game/Actors/Stage/StageAsset.h"
#include "Core/Actor.h"

class DarkStageGroundBrazierActor :public Actor
{
public:
    DarkStageGroundBrazierActor(const std::string& actorName) :Actor(actorName) {}
    virtual ~DarkStageGroundBrazierActor() = default;
    void Initialize(const Transform& transform)override{}
    void SetModel(const std::shared_ptr<StageAsset>& stageAsset);

private:
    // 地面の火鉢のモデル
    std::shared_ptr<MeshComponent> brazierMeshComponent;
};