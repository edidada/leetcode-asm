# LeetCode 1137. N-th Tribonacci Number
# int tribonacci(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# T0 = 0, T1 = 1, T2 = 1，Tn = Tn-1 + Tn-2 + Tn-3，三项滚动迭代

    .text
    .globl  tribonacci
    .type   tribonacci, @function
tribonacci:
    cmpl    $1, %edi
    jle     .Ltri_small
    xorl    %eax, %eax              # a = T0
    movl    $1, %ecx                # b = T1
    movl    $1, %edx                # c = T2
    movl    $2, %r8d                # i
.Ltri_loop:
    cmpl    %edi, %r8d
    jge     .Ltri_done
    leal    (%rax,%rcx), %r9d
    addl    %edx, %r9d              # next = a + b + c
    movl    %ecx, %eax
    movl    %edx, %ecx
    movl    %r9d, %edx
    incl    %r8d
    jmp     .Ltri_loop
.Ltri_done:
    movl    %edx, %eax
    ret
.Ltri_small:
    movl    %edi, %eax
    ret
    .size   tribonacci, .-tribonacci

    .section .note.GNU-stack,"",@progbits