# LeetCode 2496. Maximum Value of a String in an Array
# int maximumValue(char **strs, int strsSize)
# 对每个字符串：若全部由数字组成，则取它的数值；否则取它的长度。
# 返回所有值中的最大值。
#
# System V AMD64 ABI: rdi = strs, esi = strsSize, 返回值 eax

    .text
    .globl  maximumValue
    .type   maximumValue, @function
maximumValue:
    xorl    %r8d, %r8d              # 最大值
    xorl    %r9d, %r9d              # 字符串下标
.Lmv_outer:
    cmpl    %esi, %r9d
    jge     .Lmv_done
    movq    (%rdi,%r9,8), %r10
    xorl    %r11d, %r11d            # 长度
.Lmv_len:
    cmpb    $0, (%r10,%r11)
    je      .Lmv_have_len
    incl    %r11d
    jmp     .Lmv_len
.Lmv_have_len:
    xorl    %ecx, %ecx              # 数字检查下标
.Lmv_num_check:
    cmpl    %r11d, %ecx
    jge     .Lmv_is_number
    movzbl  (%r10,%rcx), %eax
    subl    $48, %eax               # '0'
    cmpl    $9, %eax
    ja      .Lmv_not_number
    incl    %ecx
    jmp     .Lmv_num_check
.Lmv_is_number:
    xorl    %edx, %edx              # 解析数值
    xorl    %ecx, %ecx
.Lmv_parse:
    cmpl    %r11d, %ecx
    jge     .Lmv_have_value
    imull   $10, %edx
    movzbl  (%r10,%rcx), %eax
    subl    $48, %eax
    addl    %eax, %edx
    incl    %ecx
    jmp     .Lmv_parse
.Lmv_not_number:
    movl    %r11d, %edx             # 非纯数字，取长度
.Lmv_have_value:
    cmpl    %r8d, %edx
    jle     .Lmv_next
    movl    %edx, %r8d
.Lmv_next:
    incl    %r9d
    jmp     .Lmv_outer
.Lmv_done:
    movl    %r8d, %eax
    ret
    .size   maximumValue, .-maximumValue

    .section .note.GNU-stack,"",@progbits