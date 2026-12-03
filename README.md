# Keyboard Gap Fix

适用于 Android 17 手势导航的 KernelSU 模块。它把键盘底部的系统栏高度设为 0 dp，并保留输入法负责绘制导航按钮的系统配置，避免 Pixel Launcher 生成覆盖删除键和换行键附近的输入法切换触区。

## 安装

从 Releases 下载 ZIP，在 KernelSU 中安装。重启后会自动应用，也可以用模块的「操作」按钮即时应用。v1.1 使用和上游相同的模块 ID，可覆盖已安装的旧版。停用或卸载模块后重启可撤销覆盖。

## 构建

用 PowerShell 7、JDK 17 或更新版及 Android SDK Build Tools 37.0.0。在仓库根目录运行：

~~~powershell
./build.ps1 -JavaHome 'C:/path/to/jdk'
~~~

ZIP 生成在 build 目录。

## 验证

在搭载 PixelOS 17 的小米 15 上即时应用后，实测搜狗魅族版和 Gboard 都启用时，原来的两个误触位置均未切换输入法。未实机重启验证。

基于 Haoyu-UT 的 [Keyboard Gap Fix](https://github.com/Haoyu-UT/HyperOS-Tweak-Modules/tree/main/keyboard-gap-fix)，上游许可证见 [LICENSE.upstream](LICENSE.upstream)。
