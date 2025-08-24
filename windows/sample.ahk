#Requires AutoHotkey v2.0

;-----------------------------------------
; Mac键盘到Windows的快捷键映射
;=========================================

; --------------------------------------------------------------
; 符号说明
; --------------------------------------------------------------
; ! = Alt键
; ^ = Ctrl键
; + = Shift键
; # = Win键（Windows徽标键，对应Mac的Command键）
;
; 调试代码示例：MsgBox("你在记事本激活时按下了Ctrl+A")

; #SingleInstance Force ; 强制单实例运行，避免重复启动多个脚本
; SetTitleMatchMode(2)  ; 设置窗口标题匹配模式：2表示"部分匹配"（标题包含关键词即生效）
; SendMode("Input")     ; 采用Input模式发送按键，速度更快且兼容性更好

; --------------------------------------------------------------
; Windows系统中的Mac风格截图（需要Windows 10的截图和草图工具）
; --------------------------------------------------------------

; ; 按Win+Shift+3截取全屏（对应Mac的Command+Shift+3）
; #+3::Send("#{PrintScreen}")

; ; 按Win+Shift+4截取屏幕部分区域（对应Mac的Command+Shift+4）
; #+4::Send("#+s")

; --------------------------------------------------------------
; 媒体键/功能键映射（通过右侧Alt键触发）
; --------------------------------------------------------------

RAlt & F7::SendInput("{Media_Prev}")    ; 右Alt+F7 → 媒体上一曲
RAlt & F8::SendInput("{Media_Play_Pause}")  ; 右Alt+F8 → 媒体播放/暂停
RAlt & F9::SendInput("{Media_Next}")    ; 右Alt+F9 → 媒体下一曲
F10::SendInput("{Volume_Mute}")    ; F10 → 音量静音
F11::SendInput("{Volume_Down}")    ; F11 → 音量减小
F12::SendInput("{Volume_Up}")      ; F12 → 音量增大

; 交换左侧Win键和左侧Alt键（模拟Mac键盘的Command键位置）
;LWin::LAlt    ; 取消注释后，左Win键会被识别为左Alt键
;LAlt::LWin    ; 取消注释后，左Alt键会被识别为左Win键（如需禁用Win键，在此行前加;）

; 映射Win+左右箭头为网页前进/后退
; 仅在上面的键位交换功能启用时生效
;LWin & Left::Send("!{Left}")  ; 左Win+左箭头 → 网页后退
;LWin & Right::Send("!{Right}") ; 左Win+右箭头 → 网页前进

; 弹出键（Mac键盘有此键，Windows映射为Insert）
;F20::SendInput("{Insert}") ; F20键在部分设备上已不识别，参考#3

; F13-F15键映射为Windows标准功能
F13::SendInput("{PrintScreen}")  ; F13 → 打印屏幕（截图）
F14::SendInput("{ScrollLock}")   ; F14 → 滚动锁定
F15::SendInput("{Pause}")        ; F15 → 暂停键

; F16-F19自定义为打开特定网页，使用说明参考官网教程
F16::Run("http://twitter.com")   ; F16 → 打开Twitter
F17::Run("http://tumblr.com")    ; F17 → 打开Tumblr
F18::Run("http://www.reddit.com") ; F18 → 打开Reddit
F19::Run("https://facebook.com") ; F19 → 打开Facebook

; --------------------------------------------------------------
; OS X系统快捷键映射
; --------------------------------------------------------------

; ; 使Win+S等效于Ctrl+S（保存功能）
; #s::Send("^s")

; ; 全选（Win+A等效于Ctrl+A）
; #a::Send("^a")

; ; 复制（Win+C等效于Ctrl+C）
; #c::Send("^c")

; ; 粘贴（Win+V等效于Ctrl+V）
; #v::Send("^v")

; ; 剪切（Win+X等效于Ctrl+X）
; #x::Send("^x")

; ; 打开文件（Win+O等效于Ctrl+O）
; #o::Send("^o")

; ; 查找（Win+F等效于Ctrl+F）
; #f::Send("^f")

; ; 撤销（Win+Z等效于Ctrl+Z）
; #z::Send("^z")

; ; 重做（Win+Y等效于Ctrl+Y）
; #y::Send("^y")

; ; 新建标签页（Win+T等效于Ctrl+T）
; #t::Send("^t")

; ; 关闭标签页（Win+W等效于Ctrl+W）
; #w::Send("^w")

; ; 关闭窗口（Win+Q等效于Alt+F4，对应Mac的Command+Q）
; #q::Send("!{F4}")

; ; 映射Win+Tab为Alt+Tab（应用切换，对应Mac的Command+Tab）
; LWin & Tab::AltTab

; ; 最小化窗口（Win+M最小化当前窗口，对应Mac的Command+M）
; #m::WinMinimize("A")  ; "A"代表活动窗口


; --------------------------------------------------------------
; OS X键盘特殊字符映射
; --------------------------------------------------------------

; Alt+L输入@
!l::SendInput("@")

; Shift+Alt+7输入\
+!7::SendInput("\")

; Alt+g输入©（版权符号）
!g::SendInput("{©}")

; Alt+o输入ø
!o::SendInput("{ø}")

; Alt+5输入[
!5::SendInput("[")

; Alt+6输入]
!6::SendInput("]")

; Alt+e输入€（欧元符号）
!e::SendInput("{€}")

; Alt+-输入–（短横线）
!-::SendInput("{–}")

; Alt+8输入{
!8::SendInput("{{}")  ; 双大括号表示转义输出单个{

; Alt+9输入}
!9::SendInput("{}}")  ; 双大括号表示转义输出单个}

; Alt+Shift++输入±（正负号）
!+::SendInput("{±}")

; Alt+r输入®（注册商标符号）
!r::SendInput("{®}")

; Alt+7输入|
!7::SendInput("|")

; Alt+w输入∑（求和符号）
!w::SendInput("{∑}")

; Alt+n输入~（波浪号）
!n::SendInput("~")

; Alt+3输入#（井号）
!3::SendInput("#")



; --------------------------------------------------------------
; 自定义特殊字符映射
; --------------------------------------------------------------

;#ö::SendInput("{[}")  ; Win+ö输入[（适合德语键盘）
;#ä::SendInput("{]}")  ; Win+ä输入]（适合德语键盘）

;^ö::SendInput("{{}")  ; Ctrl+ö输入{（适合德语键盘）
;^ä::SendInput("{}}")  ; Ctrl+ä输入}（适合德语键盘）


; --------------------------------------------------------------
; 应用程序专属映射
; --------------------------------------------------------------

; 新增注释：因为不符合语法，所以注释了
; ; Google Chrome浏览器
; #IfWinActive("ahk_class Chrome_WidgetWin_1")  ; 仅在Chrome窗口激活时生效

; ; Win+Alt+I打开开发者工具（对应Mac的Command+Alt+I）
; #!i::Send("{F12}")

; ; Win+Alt+U查看网页源代码（对应Mac的Command+Alt+U）
; #!u::Send("^u")

; #IfWinActive  ; 结束Chrome专属映射，后续恢复全局生效
