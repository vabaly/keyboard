#Requires AutoHotkey v2.0

; ==============================================
; 基础符号约定
; ==============================================
; ! 代表 Alt 键（对应 macOS 的 Command 键的位置）
; ^ 代表 Ctrl 键
; + 代表 Shift 键
; # 代表 Win 键
; :: 是热键定义分隔符，左侧是「触发键」，右侧是「执行动作」

; ==============================================
; 脚本初始化设置
; ==============================================
; 参数解释：https://www.doubao.com/thread/wad989736134d7618
; 强制单实例运行，避免重复启动多个脚本（重复运行时会替换旧实例）
#SingleInstance Force
; 设置窗口标题匹配模式：2表示"部分匹配"（标题包含关键词即生效）
SetTitleMatchMode(2)

; 1. 文本操作（全局生效）
!c::Send("^c")    ; 复制（对应 Command+C）
!v::Send("^v")    ; 粘贴（对应 Command+V）
!+v::Send("^+v")  ; 无格式粘贴（对应 Command+Shift+V）
!x::Send("^x")    ; 剪切（对应 Command+X）
!a::Send("^a")    ; 全选（对应 Command+A）
!z::Send("^z")    ; 撤销（对应 Command+Z）
!y::Send("^y")    ; 重复上一步操作（对应 Command+Y）
!+z::Send("^y")   ; Win + Shift + Z → Ctrl + Y（重做）
!s::Send("^s")    ; 保存（对应 Command+S）
!r::Send("^r")    ; 刷新

; 2. 窗口操作（全局生效）
!w::Send("^w") ; 关闭当前窗口（对应 Command+W）
!q::Send("!{F4}") ; 退出应用（对应 Command+Q，部分应用需单独适配）
!m::WinMinimize("A") ; 最小化窗口（对应 Command+M，"A"代表活动窗口）
!t::Send("^t") ; 新建标签页（对应 Command+T）

; 3. 文件操作
; 打开文件（对应 Command+O）
!o::Send("^o")
; 查找（对应 Command+F）
!f::Send("^f")

; 4. 截图操作
; 截取全屏（对应Mac的Command+Shift+3）
!+3::Send("#{PrintScreen}")
; 截取屏幕部分区域（对应Mac的Command+Shift+4）
!+4::Send("#+s")

; 5. 光标移动快捷键
; Alt + 左右方向键 → 移动到行首/行尾（对应 Mac 的 Command + ←/→）
!Left::Send "{Home}"    ; Alt + 左箭头 → 光标跳至当前行首
!Right::Send "{End}"    ; Alt + 右箭头 → 光标跳至当前行尾
; Win + 左右方向键 → 移动到词首/词尾（对应 Mac 的 Option + ←/→）
#Left::Send "^{Left}"
#Right::Send "^{Right}"
; Alt + 上下方向键 → 移动到文档开头/结尾（对应 Mac 的 Command + ↑/↓）
!Up::Send "^{Home}"     ; Alt + 上箭头 → 光标跳至文档开头
!Down::Send "^{End}"    ; Alt + 下箭头 → 光标跳至文档结尾

; 6. 选中文本快捷键
; Shift + Alt + 左右 → 选中到行首/行尾（对应 Mac 的 Shift + Command + ←/→）
+!Left::Send "+{Home}"  ; Shift + Alt + 左箭头 → 选中从光标到行首
+!Right::Send "+{End}"  ; Shift + Alt + 右箭头 → 选中从光标到行尾
; Shift + Win + 左右 → 选中到词首/词尾（对应 Mac 的 Shift + Option + ←/→）
+#Left::Send "^+{Left}" ; Shift + Win + 左箭头 → 选中从光标到上一个词首
+#Right::Send "^+{Right}" ; Shift + Win + 右箭头 → 选中从光标到下一个词尾
; Shift + Alt + 上下 → 选中到文档开头/结尾（对应 Mac 的 Shift + Command + ↑/↓）
+!Up::Send "^+{Home}"   ; Shift + Win + 上箭头 → 选中从光标到文档开头
+!Down::Send "^+{End}"  ; Shift + Win + 下箭头 → 选中从光标到文档结尾

; 7. 删除操作快捷键
!BackSpace::
{
  Send "+{Home}"       ; 先移动到行首
  Sleep 10            ; 短暂延迟确保操作生效
  Send "{BackSpace}"     ; 删除选中内容
}
; !BackSpace::Send "{Home}{Delete}"
; Win + Delete → 删除到词首（对应 Mac 的 Option + Delete）
#BackSpace::Send "^{BackSpace}" ; Win + Delete → 删除从光标到下一个词首

; 8. 插入新行
; Alt + Enter → 在当前行下方插入新行（类似 Mac 部分编辑器的 Command + Enter）
!Enter::Send "^{Enter}"
; Shift + Alt + Enter → 在当前行上方插入新行
+!Enter::Send "^+{Enter}"

; 9. 其他
; 注释
!/::Send "^/"
