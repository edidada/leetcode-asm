# LeetCode 821. Shortest Distance to a Character
# int *shortestToChar(char *s, char c, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, sil = c, rdx = returnSize
# 先从左向右记录最近目标字符的距离，再从右向左取较小值

    .text
    .globl  shortestToChar
    .type   shortestToChar, @function
shortestToChar:
    leaq    distance_result(%rip), %r8
    movb    %sil, %r9b              # 目标字符
    xorl    %ecx, %ecx
.Lstc_find_end:
    cmpb    $0, (%rdi,%rcx)
    je      .Lstc_have_length
    incl    %ecx
    jmp     .Lstc_find_end
.Lstc_have_length:
    movl    %ecx, (%rdx)
    testl   %ecx, %ecx
    jz      .Lstc_done
    movl    $-100000, %r10d         # 上一次出现位置
    xorl    %ecx, %ecx
.Lstc_forward:
    cmpb    %r9b, (%rdi,%rcx)
    jne     .Lstc_forward_store
    movl    %ecx, %r10d
.Lstc_forward_store:
    movl    %ecx, %eax
    subl    %r10d, %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    cmpl    (%rdx), %ecx
    jl      .Lstc_forward
    movl    $100000, %r10d
    movl    (%rdx), %ecx
    decl    %ecx
.Lstc_backward:
    testl   %ecx, %ecx
    js      .Lstc_done
    cmpb    %r9b, (%rdi,%rcx)
    jne     .Lstc_backward_store
    movl    %ecx, %r10d
.Lstc_backward_store:
    movl    %r10d, %eax
    subl    %ecx, %eax
    movl    (%r8,%rcx,4), %r11d
    cmpl    %r11d, %eax
    cmovl   %eax, %r11d             # 取两方向较小值
    movl    %r11d, (%r8,%rcx,4)
    decl    %ecx
    jmp     .Lstc_backward
.Lstc_done:
    movq    %r8, %rax
    ret
    .size   shortestToChar, .-shortestToChar

    .bss
    .align  4
distance_result:
    .zero   40000

    .section .note.GNU-stack,"",@progbits
