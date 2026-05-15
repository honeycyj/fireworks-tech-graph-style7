# 实验室技术图表工具

面向实验室内部技术文档、方案汇报和架构说明的 Codex Skill。它把截图、草图或文字描述整理成统一风格的技术图表，并同时导出可编辑 SVG 和 2x PNG。

![实验室技术图表工具图标](assets/icon.svg)

## 适合做什么

- 根据截图重绘架构图、流程图、信号链路图、状态机图、模块关系图
- 统一实验室技术图表的视觉风格
- 生成可继续编辑的 SVG
- 生成适合文档、PPT、飞书/钉钉分享的 2x PNG

## 默认风格

当前仓库只保留并强化了常用的 style7 模板：

- 背景色：`#F5F5F7`
- 主题强调色：`#9146FF`
- 不生成标题和副标题
- 默认输出：`SVG + 3840px 宽 2x PNG`
- 节点以白色卡片、浅灰边框、少量紫色强调为主

## 安装

如果仓库仍使用当前地址：

```bash
npx skills add honeycyj/fireworks-tech-graph-style7
```

如果你已在 GitHub 将仓库重命名为 `lab-tech-diagram-tool`，使用：

```bash
npx skills add honeycyj/lab-tech-diagram-tool
```

安装后进入 skill 目录安装 PNG 渲染依赖：

```bash
cd ~/.codex/skills/lab-tech-diagram-tool
npm install
```

如果你安装时仍使用旧仓库名，目录可能是：

```bash
cd ~/.codex/skills/fireworks-tech-graph-style7
npm install
```

安装完成后重启 Codex。

## 使用方式

在 Codex 中上传一张图，然后直接说：

```text
根据这张图生成
```

或更明确一点：

```text
根据这张截图，按实验室技术图表工具的默认风格生成 SVG 和 2x PNG
```

工具会默认输出到当前工作区：

```text
generated-diagrams/<图表名称>-style7.svg
generated-diagrams/<图表名称>-style7-2x.png
```

## 常用提示词

```text
根据这张图生成，要求贴近 style7 风格，不要标题，输出 SVG 和 2x PNG。
```

```text
把这张架构图重新排版，减少高度，保持模块关系不变，使用实验室主题色。
```

```text
根据截图重绘为可编辑 SVG，节点文字保持中文，箭头关系保持一致。
```

```text
这张图信息太密，帮我做部分布局优化，但不要改变业务含义。
```

## 手动导出已有 SVG

如果你已经有 SVG 文件，可以用内置脚本重新校验并导出 2x PNG：

```bash
~/.codex/skills/lab-tech-diagram-tool/scripts/export-style7-2x.sh ./diagram.svg
```

或旧安装目录：

```bash
~/.codex/skills/fireworks-tech-graph-style7/scripts/export-style7-2x.sh ./diagram.svg
```

脚本会执行：

- SVG XML 语法检查
- 标签闭合检查
- marker 引用检查
- 箭头碰撞基础检查
- PNG 导出

## 输出规范

推荐输出路径：

```text
generated-diagrams/
├── example-style7.svg
└── example-style7-2x.png
```

推荐交付方式：

- 文档/PPT 中使用 PNG
- 后续改文字、调布局时使用 SVG
- 需要再次导出时运行 `export-style7-2x.sh`

## 目录说明

```text
.
├── SKILL.md                    # Codex Skill 主说明
├── assets/icon.svg             # 仓库图标
├── references/style-7-openai.md # 实验室定制 style7 规范
├── scripts/export-style7-2x.sh # 默认导出脚本
├── scripts/render-png.mjs      # Node PNG 渲染器
├── scripts/validate-svg.sh     # SVG 校验脚本
└── templates/                  # SVG 模板
```

## 分享给其他人

1. 确认 GitHub 仓库是公开仓库，或对方有访问权限。
2. 让对方执行安装命令。
3. 让对方安装依赖并重启 Codex。
4. 在 Codex 中上传截图并输入生成指令。

```bash
npx skills add honeycyj/lab-tech-diagram-tool
cd ~/.codex/skills/lab-tech-diagram-tool
npm install
```

如果仓库还没有重命名，则使用：

```bash
npx skills add honeycyj/fireworks-tech-graph-style7
cd ~/.codex/skills/fireworks-tech-graph-style7
npm install
```

## 许可

MIT
