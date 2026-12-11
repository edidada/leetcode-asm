# LeetCode 2342. Max Sum of a Pair With Equal Sum of Digits
# int maximumSum(int *nums, int numsSize)
# 数位和的范围只有 0..81，用数组记录每个数位和下最大的两个数。
# 遍历时维护这两个值，若第二个数存在就用二者之和更新答案。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumSum
    .type   maximumSum, @function
maximumSum:
    pushq   %r12
    movl    $-1, %r12d              # best answer, -1 表示还没有配对
    leaq    ms_top(%rip), %r8
    movq    %r8, %rdx
    xorl    %eax, %eax
    movl    $164, %r10d
.Lms_zero_top:
    movl    %eax, (%rdx)
    addq    $4, %rdx
    decl    %r10d
    jnz     .Lms_zero_top
    xorl    %ecx, %ecx              # index
.Lms_loop:
    cmpl    %esi, %ecx
    jge     .Lms_done
    movl    (%rdi,%rcx,4), %r11d    # value
    movl    %r11d, %eax
    xorl    %r9d, %r9d              # digit sum
.Lms_digits:
    testl   %eax, %eax
    jz      .Lms_digits_done
    xorl    %edx, %edx
    movl    $10, %r10d
    divl    %r10d
    addl    %edx, %r9d
    jmp     .Lms_digits
.Lms_digits_done:
    shll    $1, %r9d                # key * 2（每组两个 dword）
    movl    (%r8,%r9,4), %eax       # largest
    cmpl    %eax, %r11d
    jle     .Lms_second
    movl    %eax, 4(%r8,%r9,4)
    movl    %r11d, (%r8,%r9,4)
    jmp     .Lms_score
.Lms_second:
    movl    4(%r8,%r9,4), %eax      # second largest
    cmpl    %eax, %r11d
    jle     .Lms_score
    movl    %r11d, 4(%r8,%r9,4)
.Lms_score:
    movl    (%r8,%r9,4), %eax
    movl    4(%r8,%r9,4), %edx
    testl   %edx, %edx
    jz      .Lms_next
    addl    %edx, %eax
    cmpl    %r12d, %eax
    jle     .Lms_next
    movl    %eax, %r12d
.Lms_next:
    incl    %ecx
    jmp     .Lms_loop
.Lms_done:
    movl    %r12d, %eax
    popq    %r12
    ret
    .size   maximumSum, .-maximumSum

    .bss
    .align  4
ms_top:
    .zero   656                     # 82 组，每组两个 dword

    .section .note.GNU-stack,"",@progbits