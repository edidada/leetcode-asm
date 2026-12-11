# LeetCode 2644. Maximum Difference by Remapping a Digit
# int minMaxDifference(int num)
# 最大数：把第一个非 9 的数字（按数值）全部改成 9；
# 最小数：把首位数字（按数值）全部改成 0。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  minMaxDifference
    .type   minMaxDifference, @function
minMaxDifference:
    pushq   %rbx
    leaq    mm_digits(%rip), %r8
    movl    %edi, %eax
    movl    $8, %ecx
.Lmm_extract:
    testl   %ecx, %ecx
    jl      .Lmm_sig_setup
    xorl    %edx, %edx
    movl    $10, %r9d
    divl    %r9d
    movl    %edx, (%r8,%rcx,4)
    decl    %ecx
    jmp     .Lmm_extract
.Lmm_sig_setup:
    xorl    %ecx, %ecx
.Lmm_sig_find:
    cmpl    $8, %ecx
    jge     .Lmm_sig_done
    cmpl    $0, (%r8,%rcx,4)
    jne     .Lmm_sig_done
    incl    %ecx
    jmp     .Lmm_sig_find
.Lmm_sig_done:
    movl    %ecx, %r9d              # 首位下标
    movl    (%r8,%rcx,4), %r11d     # 首位数值
    movl    $-1, %r10d
.Lmm_max_loop:
    cmpl    $9, %ecx
    jge     .Lmm_mb_setup
    movl    (%r8,%rcx,4), %edx
    cmpl    $9, %edx
    je      .Lmm_max_next
    movl    %edx, %r10d
    jmp     .Lmm_mb_setup
.Lmm_max_next:
    incl    %ecx
    jmp     .Lmm_max_loop
.Lmm_mb_setup:
    xorl    %eax, %eax
    movl    %r9d, %ecx
.Lmm_mb:
    cmpl    $9, %ecx
    jge     .Lmm_mb_done
    movl    (%r8,%rcx,4), %edx
    cmpl    %r10d, %edx
    jne     .Lmm_mb_store
    movl    $9, %edx
.Lmm_mb_store:
    imull   $10, %eax
    addl    %edx, %eax
    incl    %ecx
    jmp     .Lmm_mb
.Lmm_mb_done:
    movl    %eax, %ebx
    xorl    %eax, %eax
    movl    %r9d, %ecx
.Lmm_mn:
    cmpl    $9, %ecx
    jge     .Lmm_mn_done
    movl    (%r8,%rcx,4), %edx
    cmpl    %r11d, %edx
    jne     .Lmm_mn_store
    xorl    %edx, %edx
.Lmm_mn_store:
    imull   $10, %eax
    addl    %edx, %eax
    incl    %ecx
    jmp     .Lmm_mn
.Lmm_mn_done:
    subl    %ebx, %eax
    negl    %eax
    popq    %rbx
    ret
    .size   minMaxDifference, .-minMaxDifference

    .bss
    .align  4
mm_digits:
    .zero   64

    .section .note.GNU-stack,"",@progbits