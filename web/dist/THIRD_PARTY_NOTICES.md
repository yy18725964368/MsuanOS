# MsuanOS 第三方组件与开源许可声明（THIRD-PARTY NOTICES）

本文件是《MsuanOS 最终用户许可协议》（同目录 `EULA.txt`）第 6 条的组成部分。

- 发行主体：重庆企客巴巴信息科技有限公司（品牌：盟算 / MsuanOS）
- 覆盖程序：`MsuanOS.exe`（桌面外壳）、`MsuanOS-Server.exe` / `MsuanOS-Server.bin`（调度服务）、
  `MsuanOS-worker.exe` / `.bin`（算力端）、`update.exe` / `update`（更新器）
- 事实来源：`go.mod`、`web/package.json`、`desktop/package.json` 与本次构建产物实际文件清单
- 原则：本软件自研部分的版权归我们所有；下列第三方组件的版权归其各自权利人所有，
  并按其**原始许可条款**提供。本文件既不扩大也不限制该等许可赋予您的权利。

## 0. 一句话结论

发行包内**不含任何 GPL / AGPL / SSPL 等强传染许可的代码链接进我们的二进制**，
全部第三方组件均为 MIT / BSD / Apache-2.0 / ISC 类宽松许可（另含一处 MPL-2.0
文件级弱 copyleft，不影响闭源分发，详见 1.1），允许商业闭源分发；
合规义务仅为「保留版权与许可声明」，本文件与随包的 `LICENSE.electron.txt`、
`LICENSES.chromium.html` 即为履行方式。模型权重与推理内核**不随包分发**，见第 3 节。

## 1. 随发行包分发的运行时组件

### 1.1 Go 依赖（静态链接进调度服务、算力端与更新器）

直接依赖：

| 模块 | 版本 | 许可 | 版权方 | 用途 |
|---|---|---|---|---|
| github.com/gorilla/websocket | v1.5.3 | BSD-2-Clause | Gorilla WebSocket Authors | 主控与算力端之间的 WebSocket 隧道 |
| github.com/go-sql-driver/mysql | v1.11.0 | MPL-2.0 | The GoSQLDriver Authors | 「数据库调用」插件的 MySQL 驱动（纯 Go） |
| github.com/jackc/pgx/v5 | v5.13.0 | MIT | Jack Christensen 及贡献者 | 「数据库调用」插件的 PostgreSQL 驱动（`stdlib` 适配层） |
| github.com/microsoft/go-mssqldb | v1.12.0 | BSD-3-Clause | The Go Authors、Microsoft Corporation | 「数据库调用」插件的 SQL Server 驱动（纯 Go） |
| github.com/shirou/gopsutil/v4 | v4.24.12 | BSD-3-Clause | WAKAYAMA Shirou 及贡献者 | CPU/内存/磁盘/网络/GPU 资源采集 |
| modernc.org/sqlite | v1.34.5 | BSD-3-Clause | The Sqlite Authors | 纯 Go 的 SQLite 实现，内嵌数据库 `data/app.db` |

间接依赖（同样被静态链接，逐项列出以保证清单完整）：

| 模块 | 版本 | 许可 |
|---|---|---|
| filippo.io/edwards25519 | v1.2.0 | BSD-3-Clause |
| github.com/dustin/go-humanize | v1.0.1 | MIT |
| github.com/ebitengine/purego | v0.8.1 | Apache-2.0 |
| github.com/go-ole/go-ole | v1.2.6 | MIT |
| github.com/golang-sql/civil | v0.0.0-20220223132316-b832511892a9 | Apache-2.0 |
| github.com/golang-sql/sqlexp | v0.1.0 | BSD-3-Clause |
| github.com/google/uuid | v1.6.0 | BSD-3-Clause |
| github.com/jackc/pgpassfile | v1.0.0 | MIT |
| github.com/jackc/pgservicefile | v0.0.0-20240606120523-5a60cdf6a761 | MIT |
| github.com/jackc/puddle/v2 | v2.2.3 | MIT |
| github.com/lufia/plan9stats | v0.0.0-20211012122336-39d0f177ccd0 | BSD-3-Clause |
| github.com/mattn/go-isatty | v0.0.20 | MIT |
| github.com/ncruces/go-strftime | v0.1.9 | MIT |
| github.com/power-devops/perfstat | v0.0.0-20210106213030-5aafc221ea8c | MIT |
| github.com/remyoudompheng/bigfft | v0.0.0-20230129092748-24d4a6f8daec | BSD-3-Clause |
| github.com/shopspring/decimal | v1.4.0 | MIT |
| github.com/tklauser/go-sysconf | v0.3.12 | BSD-3-Clause |
| github.com/tklauser/numcpus | v0.6.1 | Apache-2.0 |
| github.com/yusufpapurcu/wmi | v1.2.4 | MIT |
| golang.org/x/crypto | v0.55.0 | BSD-3-Clause |
| golang.org/x/sync | v0.25.0 | BSD-3-Clause |
| golang.org/x/sys | v0.50.0 | BSD-3-Clause |
| golang.org/x/text | v0.44.0 | BSD-3-Clause |
| modernc.org/libc | v1.55.3 | BSD-3-Clause |
| modernc.org/mathutil | v1.6.0 | BSD-3-Clause |
| modernc.org/memory | v1.8.0 | BSD-3-Clause |

- 各模块许可原文位于 Go 模块缓存中的 `LICENSE` 文件，上游仓库地址即模块路径；
  需要纸质/电子副本时按第 5 节索取。
- `modernc.org/sqlite` 是 SQLite 的 Go 移植。SQLite 本身为**公有域（public domain）**，
  该移植代码按其 BSD-3-Clause 提供；发行包内不含 `sqlite3.dll`/`sqlite3.c`。
- 三个数据库驱动均为**纯 Go 实现**，不引入 CGO，也不要求目标机安装 MySQL/
  PostgreSQL/SQL Server 客户端或 ODBC 驱动；`modernc.org/sqlite` 仅供内嵌库使用，
  不作为「数据库调用」的数据源方言。
- `github.com/go-sql-driver/mysql` 采用 MPL-2.0：这是**文件级**弱 copyleft，只要求该
  驱动自身的源文件在修改后继续以 MPL-2.0 提供，不会传染与其一同链接的本软件自研代码，
  也不要求本软件开源；其源码可随时从上游公开仓库获取。

### 1.2 Go 工具链与标准库

二进制由 Go 工具链静态编译，包含 Go 运行时与标准库代码。
Go 项目采用 BSD-3-Clause（其内部含 Apache-2.0 与 Public Domain 子部件），
允许闭源静态链接与再分发；上游：<https://go.dev/> 、<https://github.com/golang/go>。

### 1.3 前端运行时（编译进 `web/dist`，由 `go:embed` 内嵌并本地提供服务）

| 组件 | 版本 | 许可 | 说明 |
|---|---|---|---|
| vue（含 @vue/* 子包） | 3.5.x | MIT | 界面框架 |
| @vue-flow/core | 1.48.2 | MIT | 工作流画布 |
| @vue-flow/background / controls / minimap | 1.3.2 / 1.1.3 / 1.5.4 | MIT | 画布附加工具 |
| @vueuse/core / @vueuse/shared | 10.11.1 | MIT | 组合式工具（vue-flow 的依赖） |
| d3-drag / d3-zoom / d3-selection / d3-interpolate / d3-color / d3-dispatch / d3-transition / d3-timer | 3.x | ISC | 画布交互与插值 |
| d3-ease | 3.0.2 | BSD-3-Clause | 缓动函数 |

界面运行时**不从 CDN 加载任何脚本、样式或字体**，全部资源随包本地提供；
界面文本中出现的第三方站点链接（模型厂商仓库、上游项目主页等）仅为超链接，
不构成随包分发，访问与否由您决定。

### 1.4 Electron 桌面外壳运行时（仅 Windows 桌面版含此部分）

| 组件 | 版本 | 许可 | 许可原文所在位置 |
|---|---|---|---|
| Electron | 33.4.11 | MIT | 发行目录 `LICENSE.electron.txt` |
| Chromium 及其全部捆绑组件 | Electron 33 内置 | BSD-3-Clause 为主，多组件混合 | 发行目录 `LICENSES.chromium.html`（逐组件列明） |
| V8 引擎（含 `snapshot_blob.bin`、`v8_context_snapshot.bin`） | 同上 | BSD-3-Clause | `LICENSES.chromium.html` |
| `ffmpeg.dll` | 同上 | 按 Chromium 所带 FFmpeg 构建的条款（BSD-3-Clause 为主，含专利与编解码器限制） | `LICENSES.chromium.html` |
| `libEGL.dll` / `libGLESv2.dll`（ANGLE） | 同上 | BSD-3-Clause | `LICENSES.chromium.html` |
| `vk_swiftshader.dll` / `vk_swiftshader_icd.json`（SwiftShader） | 同上 | Apache-2.0 | `LICENSES.chromium.html` |
| `vulkan-1.dll`（Vulkan Loader，Khronos） | 同上 | Khronos Apache-2.0 风格许可 | `LICENSES.chromium.html` |
| `icudtl.dat`（ICU 数据，含 Unicode / CLDR 数据） | 同上 | ICU 许可 + Unicode / CLDR 声明 | `LICENSES.chromium.html` |
| `locales/*.pak`、`resources.pak`、`chrome_*.pak` | 同上 | 随 Chromium 各组件许可 | `LICENSES.chromium.html` |
| `d3dcompiler_47.dll` | 微软 Direct3D 运行库组件 | 微软可再分发条款（非开源，按微软再分发规则随 Electron 提供） | 微软 Direct3D Redistributable 条款 |

说明：`d3dcompiler_47.dll` 与上述 Chromium 组件均由 Electron 官方发行版带入，
我们未对其修改、未对其另行授权；您对它们的使用直接适用其原始条款。

### 1.5 安装包（仅 Windows 安装版）

安装向导弹窗展示的许可文本即同目录/仓库内的 `installer/EULA.txt`。
Inno Setup 与 electron-builder 的 NSIS 模板属构建工具，不随程序分发（见第 4 节）。

## 2. 界面与文档中的其他第三方内容

- 图标与图形：`MsuanOS.ico`、`msuanos.svg`、`msuanos.png`、`msuanos-wordmark.png`
  为我们自制并享有权利的作品，属第 7 节商标范围，不适用开源许可。
- 模型字典中的名称、厂商名与标识归各自权利人；我们仅作识别性指代，
  不构成赞助、背书或联合品牌关系。
- 文档中引用的法规名称（欧盟《人工智能法》、中国《生成式人工智能服务管理暂行办法》、
  《人工智能生成合成内容标识办法》等）为客观指称，我们不提供法律意见。

## 3. 不随发行包分发、但您需要自行接受许可的组件

以下内容由**您（部署方）从第三方官方渠道自行取得**，我们不复制、不再分发、
不对其授权，也不对其作出任何担保：

| 内容 | 上游 | 典型许可 | 取得入口 |
|---|---|---|---|
| 推理内核 `llama-server` | ggml-org/llama.cpp | MIT（CUDA / Vulkan 等厂商构建版本另附该厂商条款） | 设备页「安装引导」指引的官方 Releases |
| 模型权重（GGUF 等） | 各模型厂商在 Hugging Face / ModelScope 的官方仓库 | Apache-2.0、各类开源模型许可、社区许可、可接受使用政策等 | 模型库页内的下载入口；默认经第三方镜像 `hf-mirror.com`，可用 `MSUANOS_HF_ENDPOINT` 改为直连官方 |
| NVIDIA CUDA / 驱动、系统运行库 | 相应厂商 | 各厂商最终用户许可协议（含再分发与使用限制） | 厂商官方渠道 |

由于该等内容不由我们分发，其许可义务（商用限制、再分发与衍生模型标注、
用途限制、备案要求、地域限制等）由您直接对权利人承担，见 `EULA.txt` 第 6.3、6.4 条。

`llama.cpp` 采用 MIT 许可，其许可原文如下，供您在把内核放入 `worker/{win|linux}/bin/`
后与内核自带的 `LICENSE` 对照留存（我们以文本形式提供，不构成随包再分发）：

```
MIT License

Copyright (c) 2013-2026 The ggml authors
Copyright (c) 2021-2026 Georgi Gerganov and contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## 4. 仅构建期使用、不随运行时分发的工具

以下工具只参与编译与打包，其代码不进入发行包；按其各自许可使用，
无需随包分发声明（列出仅为透明度与供应链可追溯）：

| 工具 | 许可 |
|---|---|
| Node.js / npm | Apache-2.0（含多种第三方子部件） |
| Vite、@vitejs/plugin-vue | MIT |
| TypeScript | Apache-2.0 |
| electron-builder 及其依赖 | MIT |
| 编译器 go-winres（exe 图标与版本资源） | MIT |
| Inno Setup 6（可选安装包路径） | 免费软件，按 jrsoftware.org 使用条款 |
| Go 工具链（构建侧） | BSD-3-Clause |

## 5. 声明的提供方式、书面副本与可替换性

按 Apache-2.0 第 4 条与各 BSD/MIT 条款的“保留声明”要求，我们履行方式如下：

1. **随包提供**：本文件位于发行目录（`THIRD_PARTY_NOTICES.md`），
   安装版同时复制进安装目录 `docs/`；Electron/Chromium 许可原文随包
   （`LICENSE.electron.txt`、`LICENSES.chromium.html`）。
2. **书面副本**：自本发行版起三年内，任何人均可通过
   `fankui@msuan.com`（主题注明「开源许可声明」）免费索取本文件所列组件的
   许可原文副本与对应源码获取指引；企业客户可要求提供 SBOM 形式的
   完整组件清单（含版本与哈希）。
3. **不可替换性**：本文件不改变任何第三方许可；若本文件与组件自带
   `LICENSE` 存在出入，**以该组件自带的许可原文为准**。
4. **上游链接**：各组件源码地址即第 1 节所列模块名/项目名（GitHub 同名仓库），
   Go 模块可通过 `go list -m <模块>@<版本>` 定位，npm 包可通过其仓库地址获取。
5. **版本对应**：本清单对应 `VERSION` 文件所载版本；升级后组件可能变动，
   以随包最新文件为准。

## 6. 许可兼容性自检结论

- 全部链接进本软件二进制的第三方代码为 MIT / BSD-2 / BSD-3 / ISC / Apache-2.0，
  与商业闭源分发兼容；无 GPL / LGPL / AGPL / SSPL 代码被静态或动态链接。
- 唯一的非宽松许可部件是 MySQL 驱动 `github.com/go-sql-driver/mysql`（MPL-2.0）：
  其 copyleft 限于该驱动自身的源文件（未修改，原样静态链接），不波及本软件
  自研代码；同理适用于它带来的 BSD-3-Clause / Apache-2.0 子部件。
- `d3dcompiler_47.dll` 为微软再分发组件，随 Electron 官方发行版原样带入，
  分发范围限于该发行版允许的再分发范围。
- 若您在 `worker/` 目录自行放置采用其他许可的内核或插件，该等组件独立存在、
  独立适用其许可，不会使本软件接受任何额外许可约束。

## 7. 商标

MsuanOS、盟算及相关标识为重庆企客巴巴信息科技有限公司的商标或产品名称。
本文件不授予任何商标使用权；第三方项目名称、徽标与商标归各自权利人所有。

---

英文要点（English summary）

*Third-party components shipped with MsuanOS are provided under their original
licences. All code linked into our binaries is MIT / BSD / ISC / Apache-2.0
licensed and compatible with commercial closed-source distribution; no
GPL/LGPL/AGPL code is linked. The Electron runtime ships `LICENSE.electron.txt`
and `LICENSES.chromium.html` covering Chromium, V8, ANGLE, SwiftShader, Vulkan
Loader, ICU and FFmpeg; `d3dcompiler_47.dll` is redistributed by Microsoft's
Direct3D redistributable terms. Model weights and the llama.cpp inference
kernel are **not** embedded or redistributed by us: the deployer downloads them
from third-party official channels and thereby accepts those third-party
licences (open-model community licences, acceptable-use policies, CUDA vendor
EULAs). On request — and for at least three years from release — we will
provide, free of charge, written copies of the licence texts and an SBOM for
the components listed above via `fankui@msuan.com`. Where this document and a
component's own `LICENSE` differ, the component's own licence prevails.
MsuanOS and MengSuan are trade marks of Chongqing Qikebaba Information
Technology Co., Ltd.; no trade-mark licence is granted herein.*
