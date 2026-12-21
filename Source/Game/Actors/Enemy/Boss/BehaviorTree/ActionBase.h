// 敵キャラクターの挙動、戦闘、表示を担当するActorの宣言。
#pragma once

class GruxEnemy;


// 行動処理基底クラス
class ActionBase
{
public:
	ActionBase(GruxEnemy* enemy) :owner(enemy) {}
	// 実行情報
	enum class State
	{
		Run,		// 実行中
		Failed,		// 実行失敗
		Complete,	// 実行成功
	};

	virtual ~ActionBase() = default;
	// 実行処理(純粋仮想関数)
	virtual ActionBase::State Run(float elapsedTime) = 0;
	virtual void ResetRuntime() {}
protected:
	GruxEnemy* owner;
};
