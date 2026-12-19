# CLaunch 帮助

本仓库包含 CLaunch 帮助文档的源文件。

同一套 HTML 文件既用于生成离线 CHM 帮助文件，也用于发布通过 GitHub Pages 提供的在线文档。

## 在线文档

### 英文

https://pyonky.github.io/CLaunch-Help/en/

### 日文

https://pyonky.github.io/CLaunch-Help/ja/

### 简体中文

https://pyonky.github.io/CLaunch-Help/zh-cn/

## 仓库结构

```text
en/
    images/        文档使用的图片
    *.htm          HTML 帮助页面
    *.hhc          HTML Help Workshop 目录文件
    *.hhk          HTML Help Workshop 索引文件
    *.hhp          HTML Help Workshop 工程文件
    help.css       帮助页面样式表
    online.css     在线文档样式表
    index.html     在线帮助框架页面
    toc.html       生成的目录页

ja/
    ...

zh-cn/
    ...            简体中文文档

tools/
    hhc_to_toc.py
    Convert_toc_EN.bat
    Convert_toc_JA.bat
    Convert_toc_ZH-CN.bat
```

## 生成 toc.html

在线目录页由对应的 `.hhc` 文件生成。

示例：

```bash
python tools/hhc_to_toc.py en/CLaunch.hhc en/toc.html --encoding cp1252 --title "CLaunch Help" --lang en

python tools/hhc_to_toc.py ja/CLaunch.hhc ja/toc.html --encoding cp932 --title "CLaunch Help" --lang ja

python tools/hhc_to_toc.py zh-cn/CLaunch.hhc zh-cn/toc.html --encoding cp936 --title "CLaunch 帮助" --lang zh-CN
```

## 字符编码

HTML Help Workshop 无法可靠支持 UTF-8 编码的工程文件。

以下文件应使用对应语言的 ANSI 代码页保存：

```text
*.hhc
*.hhk
*.hhp
```

HTML 帮助页面（`*.htm`）可以使用 UTF-8 编码保存。

## 中文 CHM

简体中文帮助文档的编译结果位于：

`dist/CLaunch_zh-cn.chm`

可使用 HTML Help Workshop 打开 `zh-cn/CLaunch.hhp` 工程文件进行编译。

## 参与贡献

欢迎提交勘误、改进建议和翻译。

如果发现文档中存在问题，请提交 Pull Request 或创建 Issue。

<br/>

------------------------------------------------------------

作者：Pyonkichi<br>
网站：https://ss1.xrea.com/pyonkichi.g1.xrea.com/<br>
&emsp; &emsp; &emsp; &nbsp; http://pyonkichi.g1.xrea.com/<br>
电子邮箱：pyonky_claunch@yahoo.co.jp

------------------------------------------------------------
