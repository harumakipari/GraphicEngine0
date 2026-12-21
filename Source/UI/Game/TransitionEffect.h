// UIの描画と操作を担当するクラスの宣言。
#pragma once
#include "Components/Easing/EasingComponent.h"
#include "UI/Widgets/Widget.h"

enum class TransitionDirection :uint8_t
{
    Close,// 画面を覆う
    Open, // 画面を開く
};

class ScaleTransitionEffect
{
public:
    void Initialize();

    void Start(TransitionDirection dir);

    void Update(float deltaTime);

    bool IsFinished() const { return isFinishTransitionPerform; }

    void OnSceneChanged() const;

private:
    std::shared_ptr<UISceneChangeComponent> sprite;
    std::shared_ptr<EasingRunner> easingRunner;
    float time = 0.0f;
    float spriteScale = 1.0f;
    bool isFinishTransitionPerform = false;

};


class FadeTransitionEffect
{
public:
    void Initialize();

    void Start(TransitionDirection dir);

    void Update(float deltaTime);

    bool IsFinished() const { return isFinishTransitionPerform; }

    void OnSceneChanged() const;
private:
    std::shared_ptr<UISceneChangeComponent> sprite;
    std::shared_ptr<EasingRunner> easingRunner;
    float time = 0.0f;
    float spriteAlpha = 1.0f;
    bool isFinishTransitionPerform = false;
};

