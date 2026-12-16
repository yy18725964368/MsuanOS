bin 目录：推理内核（按模态分目录）
================================
本目录按推理模态分成三个子目录，worker 只从对应子目录读取内核，放错位置不会被发现：

  bin/text/    文生文内核：llama-server(.exe)（llama.cpp 官方 Releases）
  bin/image/   文生图内核：sdc(.exe) / sd / stable-diffusion / comfyui（stable-diffusion.cpp 或 ComfyUI）
  bin/video/   文生视频内核：comfyui(.exe) 等（ComfyUI 视频工作流：Wan / HunyuanVideo 等）

约定
----
1. 每个子目录放该模态的一套自包含内核（可执行文件与同目录依赖 DLL 全部放入，
   文件名保持官方发行名不变）。
2. 目录内可放 kernel.json 显式声明入口，避免同名辅助文件干扰判定：
     {"engine": "stable-diffusion.cpp", "bin": "sdc.exe"}
   不写 kernel.json 时按内置的主流引擎文件名清单自动探测。
3. 旧版平铺位 bin/llama-server(.exe) 仍然兼容（升级不强制搬文件）；
   新装或更换内核请一律放入 bin/text/。
4. 权重安装方式不变：仍只认上层 models/ 目录（子目录名 = 模型名）。
   生图/生视频模型文件（safetensors 等）同样放入 models/ 对应模型目录。
