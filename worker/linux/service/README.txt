service 目录：业务流水线节点插件工具包
====================================
本目录按模态存放业务流水线（Pipeline）节点的插件工具文件包，是 worker
对外提供多模态能力的「说明书 + 编排素材」：

  service/image/   文生图节点工具包（提示词优化 → 参数校验 → 推理 → 审核 → 输出）
  service/video/   文生视频节点工具包（提示词优化 → 分镜 → 参数校验 → 推理 → 审核 → 输出）

每个包内的 package.json（schema msuanos-svc-node-v1）声明：
- modality：对应 bin/{模态} 的内核位；
- engine：内核目录、认可的引擎名与调用端点约定；
- nodes：该模态可编排的流水线节点清单（key/title/type/io）。

工作方式
--------
1. worker 启动与心跳时扫描本目录，把「内核是否就绪 + 节点包清单」随心跳上报，
   master 在 /api/cluster/modalities 汇总展示各设备的多模态能力。
2. 工作流编排（master internal/workflow）按节点包声明的 io 与 type 组链：
   llm 节点走 bin/text 内核实例，kernel 节点按 engine 声明调对应模态内核。
3. 包是纯数据文件，可整目录替换升级；删掉某个子目录即下线该模态的节点编排，
   不影响其余模态。文生文模态无需本目录（沿用既有大模型卡片链路）。
