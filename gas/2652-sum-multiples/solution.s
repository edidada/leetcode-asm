# LeetCode 2652. Sum Multiples
# int sumOfMultiples(int n)
# 累加 [1, n] 中能被 3、5 或 7 整除的数。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  sumOfMultiples
    .type   sumOfMultiples, @function
sumOfMultiples:
    xorl    %r9d, %r9d              # sum = 0
    movl    $1, %ecx
.Lsm_loop:
    cmpl    %edi, %ecx
    jg      .Lsm_done

    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $3, %r8d
    divl    %r8d
    testl   %edx, %edx
    jz      .Lsm_add

    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $5, %r8d
    divl    %r8d
    testl   %edx, %edx
    jz      .Lsm_add

    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $7, %r8d
    divl    %r8d
    testl   %edx, %edx
    jnz     .Lsm_next

.Lsm_add:
    addl    %ecx, %r9d
.Lsm_next:
    incl    %ecx
    jmp     .Lsm_loop

.Lsm_done:
    movl    %r9d, %eax
    ret
    .size   sumOfMultiples, .-sumOfMultiples

    .section .note.GNU-stack,"",@progbits