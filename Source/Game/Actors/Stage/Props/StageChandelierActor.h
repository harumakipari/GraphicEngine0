// ステージ上の環境・ギミックを担当するActorの宣言。
#pragma once
#include "Core/Actor.h"
#include "Components/Easing/EasingComponent.h"
#include "Components/Render/PointLightComponent.h"

class DarkStageChandelierActor :public Actor
{
public:
    DarkStageChandelierActor(const std::string& actorName) :Actor(actorName) {}
    virtual ~DarkStageChandelierActor() = default;
    void Initialize(const Transform& transform)override;
    void Update(float deltaTime) override;

    // 炎の光のスケールを0にする関数
    void SetFireScaleToZero();

    // 炎の光のスケールを戻す関数
    void ResetFireLightScale(float duration);
private:
    // シャンデリアのモデル
    std::shared_ptr<SkeletalMeshComponent> chandelierMeshComponent;
    // シャンデリアの炎の球体のモデル
    std::vector <std::shared_ptr<InstanceMeshComponent>> sphereMeshComponents;

    std::unique_ptr<EasingRunner> easingRunner;
    float easingFactor = 0.0f;

    DirectX::XMFLOAT3 initFireScale = { 0.01f,0.02f,0.01f };

    float swingTime = 0.0f;
    float swingSpeed = 1.5f;     // 揺れる速さ
    float swingAngle = 10.0f;    // 最大角度（度）
};

class DarkStageFireBowlActor :public Actor
{
public:
    DarkStageFireBowlActor(const std::string& actorName) :Actor(actorName) {}
    virtual ~DarkStageFireBowlActor() = default;
    void Initialize(const Transform& transform)override;
private:
    // モデル
    std::shared_ptr<SkeletalMeshComponent> meshComponent;
};

class DarkStageTorchSconceActor :public Actor
{
public:
    DarkStageTorchSconceActor(const std::string& actorName) :Actor(actorName) {}
    virtual ~DarkStageTorchSconceActor() = default;
    void Initialize(const Transform& transform)override;
private:
    // モデル
    std::shared_ptr<SkeletalMeshComponent> meshComponent;
};


// 絵画
class DarkStagePaintingActor :public Actor
{
public:
    enum class PaintType :uint8_t
    {
        MainRoom,
        JailRoom,
        Hallway,
    };

    DarkStagePaintingActor(const std::string& actorName) :Actor(actorName) {}
    virtual ~DarkStagePaintingActor() = default;
    void Initialize(const Transform& transform)override;
    void SetType(PaintType paintType);
private:
    // モデル
    std::shared_ptr<SkeletalMeshComponent> meshComponent;
    // ポイントライトコンポーネント
    std::shared_ptr<PointLightComponent> pointLightComponent;
    PaintType paintType = PaintType::MainRoom;
};
