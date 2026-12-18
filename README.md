# A Sky Full of Stars — 画廊补全补丁 v1.3

Steam 版《A Sky Full of Stars 仰望夜空的星辰》画廊扩展补丁：补回画廊缺失的 **33 个多图 CG 条目** 和 **17 个 SCENE 场景回放**。

> 本补丁包含成人向 H 场景内容，仅适合 18 岁以上玩家。

## 补丁功能

- **插画 · 新增 33 个多图 CG 条目**：画廊「插画」第 **8–10 页**新增 33 个 H 场景 CG 条目，共 **463 条画面记录**。每个条目包含多张可切换画面，进入 CG 查看界面后**点击画面任意处 = 下一张**，看完自动回到原页。
- **画廊 · 新增 SCENE 标签**：画廊顶部新增「SCENE」标签，恢复正传的 **17 个场景回放**（2 页：第 1 页 12 个，第 2 页 5 个）。点击缩略图即可进入回放。
- **保留原版内容**：原有 76 个画廊条目、成就逻辑与游戏流程不变。
- **v1.3 修复**：修复 SCENE 第 2 页 5 个缩略图点击无响应的问题（回放分派改为页号 + 页内序号）。
- **不改存档**：只替换 5 个资源文件，不改存档、成就数据。

## 使用条件（重要）

**本补丁是《A Sky Full of Stars 内容还原补丁》v1.0.6 的叠加扩展，不是独立的内容补全补丁。**

必须同时满足：

1. 拥有 Steam 版《A Sky Full of Stars》（App ID 745960）。
2. **先安装** [《A Sky Full of Stars 内容还原补丁》](https://github.com/Madao-1639/A_Sky_Full_of_Stars_Content_Restoration_Patch) **v1.0.6**，并确认它安装成功。
3. 安装本补丁前先关闭游戏。

**纯原版 Steam 不能直接装本补丁。** 实测：纯原版 + 只装 v1.3 时，「插画」第 8 页可显示，但点第一个缩略图会弹 `ErrorLog`（LUA(0)），无法进入 CG；因为 33 组 CG 素材、还原剧情脚本、语音与文本都在内容还原补丁里。

| 游戏当前状态 | 能否使用本补丁 |
|---|---|
| 纯 Steam 原版 | 不可用 → 先装内容还原补丁 v1.0.6 |
| 已装内容还原补丁 v1.0.6 | 可以，按下方步骤安装本补丁 |
| 已装本补丁 v1.3 | 可以，直接启动 |

Steam「验证游戏文件完整性」会把内容还原补丁和本补丁都还原掉。验证后要按顺序重来：**纯原版 → 内容还原补丁 v1.0.6 → 本补丁 v1.3**。

## 安装步骤

1. 确认已安装《A Sky Full of Stars 内容还原补丁》v1.0.6。
2. 关闭游戏。
3. 双击 `install.bat`；它会自动检测游戏目录，按提示确认路径后自动备份并覆盖 5 个文件。也可以把游戏文件夹（内有 `AdvHD.exe`）拖到 `install.bat` 上运行。
4. 从 Steam 启动游戏，进入「画集」：
   - 顶部有「插画 / SCENE / 背景音乐」三个标签；
   - 「插画」第 8–10 页是新增的 33 个多图 CG；
   - 「SCENE」是两页 17 个场景回放。

也可以手动替换：把 `files\` 下的 `Rio.arc`、`SysGraphic.arc`、`Script.arc` 复制到游戏根目录覆盖，把 `files\zh-CN\Script.arc`、`files\zh-CN\SysGraphic.arc` 复制到 `zh-CN\` 子目录覆盖。

原版备份目录：`<游戏目录>\_GalleryCG_Patch_Backup\`（**不要删除**，卸载时要用）。

## 卸载 / 回滚

- 双击 `uninstall.bat`：从 `_GalleryCG_Patch_Backup\` 恢复 5 个文件。恢复后的状态是 **已装内容还原补丁 v1.0.6**，不是纯原版。
- 要回到纯原版：Steam → 右键游戏 → 属性 → 已安装文件 → 验证游戏文件完整性。
- 备份目录被删时，也可用 Steam 验证完整性恢复。

## 文件清单（v1.3）

| 相对游戏目录路径 | 大小（字节） | SHA-256 |
|---|---:|---|
| `Rio.arc` | 9,127,501 | `014e5b276f407dec27b28cd7e1ec797e1ea9fb338b013a354408843d62a165cb` |
| `SysGraphic.arc` | 48,626,527 | `b261d52a3f0372502b02726d463161b354e15cde02b3e3a21df336a4ba5f5ba7` |
| `Script.arc` | 449,543 | `e23ee05cd57c130e1ced70e15b87dcad25bc37f3ff34f75fb4038e679b44e6ea` |
| `zh-CN\Script.arc` | 3,219 | `8a9921e350a7ef106931b33498e77cd298c17f477e54dfaf4170bb3fb08b64c0` |
| `zh-CN\SysGraphic.arc` | 16,759,489 | `9933201f78891c3fc35bc7c8cbcedce31541e6f5adeee30ef263f22305f5b05c` |

```text
gallery_cg_patch\
├─ install.bat      一键安装
├─ uninstall.bat    一键卸载 / 回滚
├─ README.md        本说明
└─ files\           补丁文件
   ├─ Rio.arc
   ├─ SysGraphic.arc
   ├─ Script.arc
   └─ zh-CN\
      ├─ Script.arc
      └─ SysGraphic.arc
```

## 测试结果

- SCENE 回放：**17/17 PASS**
- 新增 CG：**33/33 PASS，463/463 画面**
- 从纯原版按「内容还原补丁 v1.0.6 → 本补丁 v1.3」的顺序重装后：全量复测 **33/33 PASS，463/463 画面**

详见 `docs/test-report.md`。

## 常见问题

- **只装本补丁能玩吗？** 不能。必须先是已安装内容还原补丁 v1.0.6 的状态。
- **Steam 验证完整性之后？** 按「纯原版 → 内容还原补丁 v1.0.6 → 本补丁 v1.3」重装。
- **会动存档吗？** 不会，存档在 `C:\Users\<用户名>\Saved Games\MoeNovel\A Sky Full of Stars`，不在游戏安装目录。
- **SCENE 是英文？** 沿用了游戏原版美术字，功能正常。
