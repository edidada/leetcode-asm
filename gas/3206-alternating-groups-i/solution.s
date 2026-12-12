# LeetCode 3206. Alternating Groups I
# int numberOfAlternatingGroups(int *colors, int colorsSize)
# 在环形数组上枚举每个长度为 3 的窗口，统计颜色交替的窗口数。
#
# System V AMD64 ABI: rdi = colors, esi = colorsSize, 返回值 eax

    .text
    .globl  numberOfAlternatingGroups
    .type   numberOfAlternatingGroups, @function
numberOfAlternatingGroups:
    xorl    %eax, %eax              # count = 0
    xorl    %ecx, %ecx              # i = 0

.Lag1_loop:
    cmpl    %esi, %ecx
    jge     .Lag1_done

    leal    1(%rcx), %edx           # i + 1
    cmpl    %esi, %edx
    jl      .Lag1_have_next
    xorl    %edx, %edx              # 回绕到 0
.Lag1_have_next:
    leal    2(%rcx), %r8d           # i + 2
    cmpl    %esi, %r8d
    jl      .Lag1_have_next2
    subl    %esi, %r8d              # 回绕
.Lag1_have_next2:
    movl    (%rdi,%rcx,4), %r9d     # colors[i]
    movl    (%rdi,%rdx,4), %r10d    # colors[i + 1]
    cmpl    %r10d, %r9d
    je      .Lag1_skip
    movl    (%rdi,%r8,4), %r11d     # colors[i + 2]
    cmpl    %r11d, %r10d
    je      .Lag1_skip
    incl    %eax

.Lag1_skip:
    incl    %ecx
    jmp     .Lag1_loop

.Lag1_done:
    ret
    .size   numberOfAlternatingGroups, .-numberOfAlternatingGroups

    .section .note.GNU-stack,"",@progbits