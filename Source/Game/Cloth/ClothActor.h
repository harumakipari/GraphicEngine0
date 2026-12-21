// ClothActor の機能を定義するヘッダーファイル。
#pragma once
#include "Core/Actor.h"
#include "ClothSimulate.h"

class DarkClothActor :public Actor
{
public:
    explicit DarkClothActor(const std::string& actorName) :Actor(actorName) {}

    void Initialize(const Transform& transform)override;

    void Update(float deltaTime)override;

    // 布を描画する
    void RenderCloth(ID3D11DeviceContext* immediateContext) const;

private:
    std::string parentName = "RootComponent";
    std::shared_ptr<SkeletalMeshComponent> meshComponent;  // ポールモデル
    std::shared_ptr<SceneComponent> clothPoint; // 布の位置
    std::unique_ptr<ClothSimulate> clothSimulate;  // クロスシミュレーション
};
