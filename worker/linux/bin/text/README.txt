bin/text —— 文生文推理内核
==========================
放置 llama.cpp 的 llama-server（Windows: llama-server.exe，Linux/macOS: llama-server），
连同其同目录依赖 DLL 一起放入本目录，文件名保持不变。

取包（按设备类型从 llama.cpp 官方 Releases 选择）：
- NVIDIA 显卡：win-cuda-x64（需已装 CUDA 运行库）或 win-vulkan-x64（无额外依赖，推荐）
- AMD / 无独显：win-vulkan-x64
- 纯 CPU：win-cpu-x64；Linux 取对应 cpu/cuda 构建

兼容说明：旧版本把内核平铺在 bin/ 下（bin/llama-server.exe），该位置仍然可用；
但新装或更换内核请放入本目录，环境检查与安装引导都以本目录为准。
