# 实验室技术图表工具

这是给实验室内部使用的 Codex Skill，用来把截图、草图或文字描述转换成统一风格的技术图表。默认生成可编辑 SVG 和 2x PNG。

## 默认能力

- 只使用实验室定制 style7
- 不输出标题和副标题
- 背景色固定为 `#F5F5F7`
- 主题强调色固定为 `#9146FF`
- 默认导出 `SVG + 3840px 宽 PNG`

## 安装

当前仓库地址：

```bash
npx skills add honeycyj/fireworks-tech-graph-style7
```

如果 GitHub 仓库已重命名为 `lab-tech-diagram-tool`：

```bash
npx skills add honeycyj/lab-tech-diagram-tool
```

安装依赖：

```bash
cd ~/.codex/skills/lab-tech-diagram-tool
npm install
```

旧目录名：

```bash
cd ~/.codex/skills/fireworks-tech-graph-style7
npm install
```

## 使用

上传截图后输入：

```text
根据这张图生成
```

或：

```text
根据这张截图，使用实验室技术图表工具默认风格生成 SVG 和 2x PNG。
```

输出路径通常为：

```text
generated-diagrams/<name>-style7.svg
generated-diagrams/<name>-style7-2x.png
```

## 手动导出

```bash
~/.codex/skills/lab-tech-diagram-tool/scripts/export-style7-2x.sh ./diagram.svg
```

旧目录名：

```bash
~/.codex/skills/fireworks-tech-graph-style7/scripts/export-style7-2x.sh ./diagram.svg
```

## 分享

把 GitHub 仓库链接发给同事，让对方执行安装命令并重启 Codex 即可。

MIT License
