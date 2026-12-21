# Veil of Aurora

## 1. 作品概要

- 制作期間: 2026年3月〜
- 制作人数: 1人
- コンセプト: 美しい世界×直感的なアクション

Direct3D 11 と C++ で制作した三人称視点のアクションゲームです。アクションゲームが苦手な人にも世界へ没入し、自分の手でボスを倒す喜びを味わってもらうことを目指しています。

独自エンジン上に、プレイヤー操作、ボス AI、GPU パーティクル、PhysX を用いた物理表現、ポストエフェクト、開発用エディタを実装しています。

## 2. 推奨プレイ環境

- OS: Windows 10 / 11
- 入力: Xbox コントローラーでのプレイを推奨
- 実行構成: `Release | x64` を推奨

## 3. 開発環境

- IDE: Visual Studio 2022
- Platform Toolset: v143
- Windows SDK: 10.0
- 言語: C++20
- グラフィックス API: Direct3D 11
- 物理エンジン: NVIDIA PhysX
- UI / デバッグ UI: Dear ImGui
- モデル形式: glTF

主な外部ライブラリは `External/` 配下に含まれています。

- PhysX
- Dear ImGui
- DirectXTK / DirectXTex
- tinygltf
- Tracy
- FastNoiseLite

## 4. ビルド・実行方法

1. Visual Studio 2022 で `GraphicEngine.sln` を開きます。
2. ソリューション構成を `Release`、ソリューション プラットフォームを `x64` に設定します。
3. ソリューションをビルドします。
4. 生成された実行ファイルを起動します。

`GraphicEngine.vcxproj` は Windows SDK 10.0、Platform Toolset v143、C++20 を設定しています。`Shader/` 配下の HLSL はプロジェクトのビルド対象であり、コンパイル済み shader は `Data/Shaders/` から読み込まれます。

## 5. ディレクトリ構成

```text
Source/
├─ Core/                 # Actor、ActorManager、基本データ構造
├─ Components/           # Transform、Mesh、Light、Collision 等の機能部品
├─ Engine/               # Framework、Scene、Input、Audio、Editor、GPU Effects
├─ Graphics/             # Direct3D 11 描画、Resource、Renderer、PostProcess
├─ Physics/              # PhysX と衝突判定
├─ Animation/            # アニメーション再生、通知、BlendSpace
├─ UI/                   # UI と画面遷移
└─ Game/                 # ゲーム固有の Scene、Actor、Controller、AI、Cloth

Shader/                  # HLSL
Data/                    # モデル、アニメーション、テクスチャ、音声、保存データ
External/                # 外部ライブラリ
```

## 6. 主要クラス構成

### 継承関係

```text
Actor
├─ Character
│  ├─ Player
│  └─ Enemy
│     ├─ GruxEnemy
│     └─ SkeletonWarriorActor
├─ Camera
│  └─ DarkCameraActor
├─ DarkStage
├─ DarkClothActor
└─ Stage furniture Actors
   ├─ DarkStageCandelabraActor
   ├─ DarkStageBrazierActor
   └─ DarkStageChandelierActor

Component
├─ SceneComponent
│  ├─ MeshComponent
│  │  ├─ SkeletalMeshComponent
│  │  ├─ StaticMeshComponent
│  │  └─ InstanceMeshComponent
│  ├─ PointLightComponent
│  ├─ ParticleComponent
│  ├─ CameraComponent
│  ├─ CollisionComponent
│  ├─ CharacterMovementComponent
│  └─ RotationComponent
├─ RigidBodyComponent
├─ InputComponent
└─ AudioSourceComponent

Scene
└─ SceneBase
   ├─ TitleScene
   ├─ LoadingScene
   └─ GameScene
```

### 所有・参照関係

```text
Scene
├─ owns: ActorManager
│  └─ owns: Actor
├─ owns: UIManager
├─ owns: CameraManager
└─ refers to: activeCamera

Actor
├─ owns: rootComponent : SceneComponent
└─ owns: ownedComponents : Component

Component
└─ refers to: owner : Actor

SceneComponent
├─ refers to: attachParent : SceneComponent
└─ owns: attachChildren : SceneComponent

SceneBase
├─ owns: LightManager
├─ owns: SceneEffectManager
├─ owns: GBuffer / FrameBuffer / Shadow / SkyMap
└─ owns: HuskParticles
```

## 7. 主な実装箇所

### グラフィックス

| 実装内容 | 主なファイル |
|---|---|
| Direct3D 11 の描画制御 | `Source/Graphics/Core/Graphics.h`、`Source/Graphics/Core/Graphics.cpp` |
| シーン描画・Render Pass | `Source/Graphics/Renderer/SceneRenderer.h`、`Source/Graphics/Renderer/SceneRenderer.cpp` |
| Deferred Lighting | `Shader/DeferredLightingPS.hlsl` |
| Volumetric Fog による光芒 | `Source/Graphics/PostProcess/FogEffect.cpp`、`Shader/VolumetricFogPS.hlsl` |
| Dither による透過 | `Shader/GltfModelPlayerDeferredPS.hlsl`、`Shader/GltfModelPlayerWeaponForwardPS.hlsl` |
| PointLight の収集・GPU 転送 | `Source/Graphics/Core/LightManager.cpp`、`Source/Components/Render/PointLightComponent.cpp` |
| エリア別 PointLight 制御 | `Source/Game/Actors/Stage/Stage.cpp`、`Source/Game/Actors/Stage/Stage.h` |
| クロスシミュレーション | `Source/Game/Cloth/ClothSimulate.cpp`、`Shader/ClothUpdateCS.hlsl`、`Shader/ClothConstraintCS.hlsl` |

`DarkStage` は MainRoom、Transition、BossRoom にステージ家具とライトを分類し、現在エリア外の `PointLightComponent` を無効化します。無効化されたライトは `LightManager` の収集対象から除外されます。

### ゲームプレイ

| 実装内容 | 主なファイル |
|---|---|
| プレイヤー操作・入力バッファ | `Source/Game/Actors/Player/Player.cpp`、`Source/Game/Actors/Player/Player.h` |
| プレイヤー状態遷移、回避、Rush | `Source/Game/Actors/Player/PlayerStateDerived.cpp`、`Source/Game/Actors/Player/PlayerStateDerived.h` |
| ボス AI、距離・相対位置判定 | `Source/Game/Actors/Enemy/Boss/GruxEnemy.cpp`、`Source/Game/Actors/Enemy/Boss/GruxEnemy.h` |
| ボスの見合い、後ずさり、横移動 | `Source/Game/Actors/Enemy/Boss/BehaviorTree/GruxRoarBT.cpp` |
| ボス第二形態への移行 | `Source/Game/Scenes/GameScene.cpp`、`Source/Game/Controllers/GamePhase2TransitionController.cpp` |
| 骸骨の物理破壊 | `Source/Game/Actors/Enemy/SkeletonWarriorEnemy.cpp`、`Source/Game/Actors/Enemy/SkeletonBodyPartActor.cpp` |

### 演出

| 実装内容 | 主なファイル |
|---|---|
| ボス撃破時の GPU 粒子化 | `Source/Game/Controllers/GameBossDeathController.cpp`、`Source/Engine/Scene/SceneBase.cpp`、`Source/Engine/Effects/HuskParticles.cpp` |
| Husk 粒子の捕捉・計算・描画 shader | `Shader/AccumulateHuskParticlePS.hlsl`、`Shader/HuskParticlesCS.hlsl`、`Shader/HuskParticlesVS.hlsl`、`Shader/HuskParticlesGS.hlsl`、`Shader/HuskParticlesPS.hlsl` |
| プレイヤー死亡演出・カメラ制御 | `Source/Game/Controllers/GamePlayerDeathController.cpp`、`Source/Game/Actors/Camera/DarkGameCamera.cpp` |
| 蝋燭の炎の揺れ | `Source/Game/Actors/Stage/Props/StageCandelabraActor.cpp` |
| 汎用 GPU パーティクル | `Source/Engine/Effects/ComputeParticleSystem.cpp`、`Shader/ComputeParticle*.hlsl` |

### 開発ツール

| 実装内容 | 主なファイル |
|---|---|
| Animation Editor | `Source/Animation/AnimationController.cpp` |
| Scene Editor | `Source/Engine/Debug/SceneEditor.cpp` |
| Effect Editor | `Source/Engine/Effects/EffectEditor.cpp` |
| エフェクト管理 | `Source/Engine/Effects/EffectManager.cpp` |
```
