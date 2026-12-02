# magpie-imagefree
[![Release](https://github.com/napstablook666/magpie-imagefree/actions/workflows/release.yml/badge.svg)](https://github.com/napstablook666/magpie-imagefree/actions/workflows/release.yml)

把 [ImageFree.net](https://imagefree.net/zh) 的免费文生图接成 Magpie 的图像模型。无需账号，也没有 API Key。

这是一个本地插件，不是 Magpie 官方插件。

## 安装

解压后进入 `magpie-imagefree` 文件夹，运行：

```powershell
.\install.cmd
```

脚本会做两件事：把当前文件夹加进 Magpie，然后启用 `imagefree`。登录时如果要求输入 Key，随便填一个值即可，ImageFree 不需要 Key。

也可以手动安装：

```powershell
magpie plugin add "解压后的 magpie-imagefree 文件夹路径"
magpie plugin login imagefree
```

装好后 Magpie 的插件列表会多一个 `ImageFree`，模型 id 是 `imagefree/imagefree`。

## 使用

```powershell
magpie tool generate_image --model imagefree/imagefree "一只在雪地里的柴犬，写实摄影"
magpie tool generate_image --model imagefree/imagefree --size 16:9 "海边日落，电影感"
```

也可以去「设置 → 模型 → 图像 → 生图模型」里选它，之后让 agent 直接调用 `generate_image`。

注意：`imagefree/imagefree` 只能用于生图，不要把它选成 T3 Code 或聊天客户端的对话模型。

## 限制

- 只支持文生图，不支持参考图、改图、蒙版。
- 比例只有 `1:1`、`3:4`、`4:3`、`9:16`、`16:9`。
- 每次一张，`n > 1` 会直接报错。
- 同一出口 IP 同时最多 3 个任务，超出时上游返回 `FREE_TASK_IP_ACTIVE`。
- 上游接口没有正式文档，随时可能改；Turnstile 现在是关闭的，打开后需要另做处理。

## 卸载

```powershell
magpie plugin rm imagefree
```
