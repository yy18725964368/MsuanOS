MsuanOS worker 安装说明（远程算力机）
====================================
本说明分三部分：A 操作 · B 法律与许可 · C 免责与责任。
许可合同全文见同目录 EULA.txt，第三方组件清单见 THIRD_PARTY_NOTICES.md。

worker 是集群中的推理物理机：主动用 TLS 拨号 master，上报本机资源与模型清单，
按 master 指令在本机 127.0.0.1:10066-10098 拉起 llama-server 实例。worker 不开任何
入站端口，全部通信走出站隧道，安全机制沿用 master 的 API Key 鉴权。

A. 操作

配置面板（推荐入口）
------------------
双击 conf.bat（Linux/mac 执行 ./conf.sh）打开本机配置面板：仅监听 127.0.0.1，
不开任何对外端口。能力：config.json 读写与入网参数、GPU 驱动可用性探测、
三模态推理内核（bin/text|image|video）与扩散权重（models/）、外置插件包
（service/）的盘存自检、worker 启停，以及内核/插件的下载与摆放引导。
面板判据与心跳上报同源：设备卡亮绿灯，面板即亮绿灯。推理器模式区可选
推理模式（大模型推理 AR / 图片视频生成 Diffusion）、运行模式（纯GPU/混合/CPU）、
Ops 算子包（自动扫描 bin/{模态}/*/plugins/ops 下已装插件包并标注驱动可用性），
权重包下拉按推理模式过滤（优先 models/{text,image,video} 二级目录，平铺兼容）。
也可按下面「四步接入」纯手工完成。

四步接入
--------
1. 拷贝整个 worker 目录到目标机器（含可执行文件、bin/、service/、脚本）。
   - Windows 用 worker/win/，Linux 用 worker/linux/。
   - bin/ 下按模态分三个子目录，各放对应推理器：
       bin/text/    文生文：llama.cpp 的 llama-server（Windows: llama-server.exe）。
       bin/image/   文生图：stable-diffusion.cpp（sdc.exe）或 ComfyUI 等。
       bin/video/   文生视频：ComfyUI 视频工作流（Wan / HunyuanVideo / LTX）等。
     发行包不预置内核（体积大且跟显卡驱动相关）：文生文从 llama.cpp 官方 Releases 取对应
     版本（NVIDIA 用 win-cuda-x64 或 win-vulkan-x64，纯 CPU 用 win-cpu-x64）解压到 bin/text/。
     每个子目录可放 kernel.json（{"engine":"...","bin":"..."}）声明引擎与主程序名；
     无 kernel.json 时按约定引擎名自动探测。老安装若仍是平铺的 bin/llama-server 依然兼容。
     内核只认这些 bin/ 子目录，放其它任何位置都不会被读到；master 设备页的
     「环境 → 推理内核 → 安装引导」有逐步说明与一键打开目录。
   - service/ 下按模态放业务流水线节点插件工具包（image/video 的 package.json），
     worker 随心跳上报，master 在集群模态面板汇总展示；详见 service/README.txt。

2. 配置 config.json（可从 config.template.json 复制）：
   - master_addr：master 的内网 IP（在 master「设备」页接入面板可一键复制完整配置）。
   - master_port：默认 10666。
   - ca_cert：master 的 CA 证书 PEM（设备页「复制 CA」）。
   - token：master 的 API Key（设备页「复制 Token」）。Key 重置后需更新此处并重连。
   - label：本机设备标签名（设备页展示用）。
   - heartbeat_sec：心跳间隔，默认 5 秒。
   - models_dir / kernel_bin：留空则用本目录下的 models/ 与 bin/text/llama-server（推荐留空）。

3. 放置模型权重：在 models/ 下按「模型名」建子目录，放入 *.gguf：
      models/qwen3-4b/Qwen3-4B-Q4_K_M.gguf
   也兼容直接把 <模型名>.gguf 散放在 models/ 下。master 建节点向导只列出心跳正常
   worker 上报的清单，故权重须先放好。

4. 启动：
   - Windows：双击 start.bat（注册与启动一体，拨上 master 即出现在设备页）。
   - Linux：  ./start.sh
   停止 / 卸载：
   - Windows：stop.bat（优雅停实例 + 向 master 注销，停止与卸载一体）。
   - Linux：  ./stop.sh

说明
----
- 实例端口由 worker 在 10066-10098 内自动分配（跳过已占用端口），每机最多 32 个实例。
- 实例仅绑 127.0.0.1，外部统一经 master 的 /v1 入口访问，由 master 按负载调度。
- 日志：logs/worker.log（worker 自身）；instances/<实例>.log（各 llama-server）。
- 资源（GPU 层数 / 上下文 / 模式）在 master「模型」菜单的节点编辑里按 worker 配置。

B. 法律与许可

许可与授权
----------
- 本程序是 MsuanOS 集群的算力端，适用与主控机同一份《最终用户许可协议》
  （EULA.txt）：非独占、不可转让的本地使用许可，与设备数量上限（社区版 3 台 /
  企业版 8 台 / 集群版 16 台）及您主控机上的授权件一致；超出上限的接入申请会被拒绝。
- 未经书面同意，不得转售、出租、托管转售或嵌入他人产品再分发。
- 本目录下的 runtime/license/（如存在）为本机授权件，与硬件摘要绑定：
  换机、拷贝到另一台机器或删改均会导致校验失败，需重新申请或重签。

第三方组件与您自取的推理内核
------------------------------
- 本程序为 Go 静态编译，依赖清单与许可见 THIRD_PARTY_NOTICES.md（均为
  MIT / BSD / Apache-2.0 / ISC 宽松许可）。
- 本发行包不内置、不再分发任何推理内核与模型权重。您从 llama.cpp 官方 Releases
  自行取入 bin/text/ 的 llama-server（以及生图/生视频内核取入 bin/image/、bin/video/），
  即表示您已阅读接受其 MIT 等对应许可；若取的是
  CUDA 等厂商构建版本，还须遵守该厂商的最终用户许可协议（含再分发与使用限制）。
- 模型权重同样由您从厂商官方仓库自行取得，开源模型社区许可、可接受使用政策
  对商用、再分发、微调、蒸馏与使用地域的限制由您自行判定与遵守。

数据与通信
----------
- 本程序只在您配置的 master_addr:master_port 上建立出站 TLS 隧道，不开任何入站端口，
  不向我们或任何第三方上报数据；仅当您在主控机上开启云服务并触发下载/更新时，
  才会经主控机产生相应对外请求（完整出网点位见 EULA.txt 第 7.2 条）。
- 经本程序处理的提示词与推理内容仅留在本机与内网，权重与日志位于
  models/ 与 logs/、instances/ 目录；停用本程序并删除本目录即清除全部本地数据。
- 管理端口与实例端口（10066-10098）仅绑 127.0.0.1，不得直接暴露公网；
  config.json 里的 token 是访问凭据，泄露即等同于模型与数据被接管，请当密码管理。

C. 免责与责任

免责与责任限制
--------------
- 在适用法律允许的最大范围内，本程序按「现状」提供，不保证模型输出真实准确、
  不保证特定硬件组合下的性能与稳定性、不保证第三方仓库/内核/权重文件的可用性与
  许可合规性，也不保证网络、电源或不可抗力情形下的连续服务。
- 长期满载会对 GPU、显存与硬盘产生损耗，风冷/供电/散热改造与硬件风险由您自行承担；
  请务必做好数据备份。
- 赔偿责任上限、法定不可排除项与您所在法域的强制性消费者保护，均适用
  EULA.txt 第十一、十二条，本处不重复列出。
- 若您利用本集群向公众提供生成或合成服务，您即为服务提供者，需自行履行属地
  AI 标识、备案与评估义务（EULA.txt 第 8 条），并遵守出口管制与禁止用途条款
  （EULA.txt 第 4、9 条）。

联系方式
--------
- 授权、隐私与数据主体请求、侵权投诉、安全漏洞报告：fankui@msuan.com
- 运营主体：重庆企客巴巴信息科技有限公司（备案信息见主控机 README.txt 第十六条）