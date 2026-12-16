bin/image —— 文生图推理内核
==========================
本目录放文生图（含图生图）模态的推理器：

0. msmedia-server（扩散模型推理器，推荐；不随包预装，需自行放置）
   - 把整个 msmedia-server 目录自包含放入本目录（入口 exe + 依赖树），
     并在本目录写入口清单 kernel.json —— 兜底扫描只认本目录直接的
     msmedia-server(.exe)，子目录形态必须靠 kernel.json 定位：
       {"engine": "msmedia-server", "bin": "msmedia-server/msmedia-server.exe"}
   - 免装 Python 独立运行；跑 SD1.5/SDXL/Flux 等 diffusers 目录式权重；
   - 用哪个模型由 config.json 的 media.image_model 指定（模型目录名），
     设备切到「图片生成」模式后看门狗自动拉起实例（10066 段端口，OpenAI
     兼容 /v1/images/generations 接口）。
用户也可自行放入其它引擎（任选其一，自包含放入）：

1. stable-diffusion.cpp（轻量单文件，SD1.5/SDXL/Flux 的 GGUF 量化）
   - Windows: sdc.exe / sd.exe，连同 DLL 一起放入；Linux: sdc / sd
2. ComfyUI 等自带入口的程序（注意其 GPL-3.0 协议传染性，商用分发自行评估）
   - 若入口文件名不在内置清单内，在本目录写 kernel.json 声明：
       {"engine": "ComfyUI", "bin": "comfyui.exe"}

判定顺序：kernel.json 清单（支持相对子路径）> 内置引擎名清单
（msmedia-server / sdc / sd / stable-diffusion / comfyui / comfy，含 .exe 变体）。
就绪后 worker 会随心跳把 image 模态（含可用扩散权重清单）上报 master。

模型权重：diffusers 目录式权重（含 model_index.json + safetensors）放入
上层 models/<模型名>/；本目录只放推理器。
