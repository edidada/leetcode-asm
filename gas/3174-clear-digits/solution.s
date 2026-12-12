# LeetCode 3174. Clear Digits
# char *clearDigits(char *s)
# 用栈保存字母：遇到字母入栈，遇到数字则弹出栈顶字母。
# 结果写入静态缓冲区并补 '\0'。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  clearDigits
    .type   clearDigits, @function
clearDigits:
    leaq    clear_digits_buf(%rip), %r8
    xorl    %edx, %edx              # stack length
    xorl    %ecx, %ecx              # i = 0

.Lcd_loop:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    je      .Lcd_done
    cmpl    $48, %eax               # '0'
    jb      .Lcd_push_char
    cmpl    $57, %eax               # '9'
    ja      .Lcd_push_char

    # 数字：删除左侧最近的字母
    testl   %edx, %edx
    jz      .Lcd_next
    decl    %edx
    jmp     .Lcd_next

.Lcd_push_char:
    movb    %al, (%r8,%rdx)
    incl    %edx

.Lcd_next:
    incl    %ecx
    jmp     .Lcd_loop

.Lcd_done:
    movb    $0, (%r8,%rdx)
    movq    %r8, %rax
    ret
    .size   clearDigits, .-clearDigits

    .bss
clear_digits_buf:
    .zero   128

    .section .note.GNU-stack,"",@progbits