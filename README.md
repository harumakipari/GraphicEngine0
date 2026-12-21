\# Veil of Aurora



\## プレイについて



\*\*Xboxコントローラーでのプレイを推奨しています。\*\*



キーボードにも対応していますが、コントローラーでのプレイを想定して制作しています。



\## 1. 作品概要



\- 制作期間：2026年3月～

\- 制作人数：1人

\- コンセプト：美しい世界×直感的なアクション



聖堂を舞台に、敵の攻撃を見極めながらジャスト回避を狙い、ラッシュによる攻撃でボスを倒す3Dアクションゲームです。



アクションゲームが苦手な人にも、ゲームの世界に没入し、自分の手でボスを倒す喜びを味わってほしいと考え、制作しました。



C++、DirectX11、HLSLを使用し、自作エンジンで開発しています。



\## 2. 開発環境



\- OS：Windows 10 / 11

\- IDE：Visual Studio 2022

\- 言語：C++20

\- グラフィックスAPI：DirectX11

\- シェーダー言語：HLSL

\- 物理エンジン：PhysX

\- モデル形式：glTF



ソースコードから実行する場合は、GraphicEngine.slnを開き、Release / x64でビルドしてください。



\## 3. 使用ライブラリ



\- PhysX

\- Dear ImGui

\- DirectXTK

\- DirectXTex

\- tinygltf

\- Tracy

\- FastNoiseLite



外部ライブラリは `External/` 配下に含まれています。



\## 4. ディレクトリ構成



```text

Source/

├─ Core/          Actor・ActorManager

├─ Components/    各種コンポーネント

├─ Engine/        エンジン共通処理・開発ツール

├─ Graphics/      描画処理

├─ Physics/       物理演算・衝突判定

├─ Animation/     アニメーション制御

├─ UI/            UI管理

└─ Game/          ゲーム固有の処理



Shader/           シェーダー

Data/             ゲームデータ

External/         外部ライブラリ

```



\## 5. 主要クラス構成



\### Actorの継承関係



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

└─ DarkClothActor

```



\### Componentの継承関係



```text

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

```



\### Sceneの継承関係



```text

Scene

└─ SceneBase

&#x20;  ├─ TitleScene

&#x20;  ├─ LoadingScene

&#x20;  └─ GameScene

```



\### 主な所有関係



```text

Scene

├─ ActorManager

│  └─ Actor（複数）

│     ├─ RootComponent

│     └─ Component（複数）

├─ UIManager

└─ CameraManager

```



Actorに必要なComponentを追加することで、

描画や移動、衝突判定などの機能を持たせています。

