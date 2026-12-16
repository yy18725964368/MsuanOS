bin/video —— 文生视频推理内核
============================
本目录放文生视频（含图生视频）模态的推理器：

0. msmedia-server（扩散模型推理器，推荐；不随包预装，需自行放置）
   - 把整个 msmedia-server 目录自包含放入本目录（入口 exe + 依赖树，
     可与 image 目录共用一份发行树，但各自需在本目录写 kernel.json），
     兜底扫描只认本目录直接的 msmedia-server(.exe)：
       {"engine": "msmedia-server", "bin": "msmedia-server/msmedia-server.exe"}
   - 免装 Python 独立运行；跑 Wan 2.x / CogVideoX / HunyuanVideo / LTX-Video
     等 diffusers 目录式权重；用哪个模型由 config.json 的 media.video_model
     指定（模型目录名），设备切到「视频生成」模式后看门狗自动拉起实例
     （异步任务接口 /v1/videos/generations + /v1/videos/{id}）。
用户也可自行放入其它引擎：

1. 独立视频推理发行版：入口可执行 + 依赖放入本目录，
   若入口文件名不在内置清单内，在本目录写 kernel.json 声明：
       {"engine": "xxx", "bin": "xxx.exe"}
2. ComfyUI 等 GPL 系程序：本地自用语义下可放入，但注意其 GPL-3.0 传染性，
   不得随我方任何分发包携带。

判定顺序：kernel.json 清单（支持相对子路径）> 内置引擎名清单
（msmedia-server / comfyui / comfy / video-forge，含 .exe 变体）。
就绪后 worker 随心跳把 video 模态（含可用扩散权重清单）上报 master；
未安装内核不影响文生文与生图模态的正常使用。

模型权重：diffusers 目录式权重（含 model_index.json + safetensors）放入
上层 models/<模型名>/ 目录。
