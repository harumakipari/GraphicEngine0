// ゲーム中のUI表示を担当するActorの宣言。
#pragma once
#include "Core/Actor.h"
#include "Graphics/Sprite/Sprite.h"

class UIImageComponent;
class StaticMeshComponent;
class DarkCameraActor;
class SkeletonWarriorActor;

class GameTutorialUIActor : public Actor
{
public:
    explicit GameTutorialUIActor(const std::string& name) : Actor(name) {}
    void Initialize(const Transform& transform) override;
    void Update(float deltaTime) override;
    void Finalize() override;
    void DrawImGuiDetails()override;

    void UpdateExplanationLayout() const;
    void SetExplanationVisible(bool visible) const;
    void HidePrompts() const;
    void UpdatePrompts(const DarkCameraActor& camera, const std::shared_ptr<SkeletonWarriorActor>& passive,const std::shared_ptr<SkeletonWarriorActor>& dodge, bool showLt, bool showY, bool showX);
    void HideRing() const;
    void UpdateRing(const DirectX::XMFLOAT3& position, float deltaTime);

private:
    // キーボードとコントローラー
    void SwitchUIControllerAndKeyboard() const;

private:
    std::shared_ptr<UIImageComponent> lockOnPrompt;
    std::shared_ptr<Sprite> lockOnKeyboardTex;
    std::shared_ptr<Sprite> lockOnControllerTex;

    std::shared_ptr<UIImageComponent> attackPrompt;
    std::shared_ptr<Sprite> attackKeyboardTex;
    std::shared_ptr<Sprite> attackControllerTex;

    std::shared_ptr<UIImageComponent> dodgePrompt;
    std::shared_ptr<Sprite> dodgeKeyboardTex;
    std::shared_ptr<Sprite> dodgeControllerTex;

    std::shared_ptr<UIImageComponent> explanation;
    std::shared_ptr<UIImageComponent> closeImage;

    std::shared_ptr<Sprite> closeKeyboardTex;
    std::shared_ptr<Sprite> closeControllerTex;


    std::shared_ptr<StaticMeshComponent> ringMesh;
    DirectX::XMFLOAT2 explanationPosition{ 620.0f, 280.0f };
    DirectX::XMFLOAT2 explanationScale{ 0.40f, 0.40f };
    DirectX::XMFLOAT2 closePosition{ 973.0f, 325.0f };
    DirectX::XMFLOAT2 closeScale{ 0.44f, 0.44f };
    DirectX::XMFLOAT2 promptOffset{ -1.0f, -63.0f };
    float promptScale = 0.36f;
    float ringPulseElapsed = 0.0f;
    DirectX::XMFLOAT3 ringPositionOffset{ 0.0f, 0.39f, 0.13f };
    DirectX::XMFLOAT3 ringScale{ 6.04f, 1.0f, 2.95f };
    DirectX::XMFLOAT3 ringColor{ 1.0f, 0.78f, 0.42f };
    float ringEmission = 7.8f;
    float ringPulseSpeed = 0.8f;
    float ringPulseMin = 0.11f, ringPulseMax = 1.00f;
};
