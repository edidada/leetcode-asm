# LeetCode 89. Gray Code
# int *grayCode(int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, rsi = returnSize
# 第 i 项为 i ^ (i >> 1)

    .text
    .globl  grayCode
    .type   grayCode, @function
grayCode:
    movq    %rsi, %r10              # returnSize
    movl    $1, %r9d
    movl    %edi, %r8d
.Lgc_shift:
    testl   %r8d, %r8d
    jz      .Lgc_shift_done
    shll    $1, %r9d                # 2^n
    decl    %r8d
    jmp     .Lgc_shift
.Lgc_shift_done:
    movl    %r9d, (%r10)
    leaq    gc_res(%rip), %r8
    xorl    %edx, %edx
.Lgc_loop:
    cmpl    %r9d, %edx
    jge     .Lgc_done
    movl    %edx, %eax
    movl    %edx, %r11d
    shrl    $1, %r11d
    xorl    %r11d, %eax             # i ^ (i >> 1)
    movl    %eax, (%r8,%rdx,4)
    incl    %edx
    jmp     .Lgc_loop
.Lgc_done:
    movq    %r8, %rax
    ret
    .size   grayCode, .-grayCode

    .bss
    .align  4
gc_res:
    .zero   16384

    .section .note.GNU-stack,"",@progbits