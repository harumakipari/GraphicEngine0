// 敵キャラクターの挙動、戦闘、表示を担当するActorの宣言。
#pragma once
#include "ActionBase.h"
#include "JudgementBase.h"

class CanPlanJumpAttack : public JudgementBase
{
public:
    using JudgementBase::JudgementBase;
    bool Judgment() override;
};

class PrepareJumpSetupTarget : public ActionBase
{
public:
    using ActionBase::ActionBase;
    State Run(float dt) override;
};

class MoveToAttackSetupTarget : public ActionBase
{
public:
    using ActionBase::ActionBase;
    State Run(float dt) override;
};

class CanPlanAnyAttack : public JudgementBase
{
public:
    using JudgementBase::JudgementBase;
    bool Judgment() override;
};

class FaceJumpPlayerIfNeeded : public ActionBase
{
public:
    using ActionBase::ActionBase;
    State Run(float dt) override;
};

class CanExecuteJumpAttack : public JudgementBase
{
public:
    using JudgementBase::JudgementBase;
    bool Judgment() override;
};

class StartJumpAttack : public ActionBase
{
public:
    using ActionBase::ActionBase;
    State Run(float dt) override;
    void ResetRuntime() override { started = false; }
private:
    bool started = false;
};

class ExecuteJumpAttack : public ActionBase
{
public:
    using ActionBase::ActionBase;
    State Run(float dt) override;
    void ResetRuntime() override;
private:
    State RunTripleJump(float dt);
    bool started = false;
    bool executionStarted = false;
    bool finishAfterAnimation = false;
    int stageHitCount = 0;
};
