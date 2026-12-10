# LeetCode 376. Wiggle Subsequence
# int wiggleMaxLength(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize
# 贪心双计数：up 与 down 各自在符号翻转时增长

    .text
    .globl  wiggleMaxLength
    .type   wiggleMaxLength, @function
wiggleMaxLength:
    xorl    %eax, %eax
    testl   %esi, %esi
    jz      .Lwm_ret
    movl    $1, %eax                # up
    movl    $1, %ecx                # down
    movl    $1, %edx                # i
.Lwm_loop:
    cmpl    %esi, %edx
    jge     .Lwm_done
    movl    (%rdi,%rdx,4), %r8d
    movl    -4(%rdi,%rdx,4), %r9d
    cmpl    %r9d, %r8d
    je      .Lwm_next
    jl      .Lwm_less
    movl    %ecx, %r10d
    incl    %r10d
    cmpl    %eax, %r10d
    jle     .Lwm_next
    movl    %r10d, %eax             # up = down + 1
    jmp     .Lwm_next
.Lwm_less:
    movl    %eax, %r10d
    incl    %r10d
    cmpl    %ecx, %r10d
    jle     .Lwm_next
    movl    %r10d, %ecx             # down = up + 1
.Lwm_next:
    incl    %edx
    jmp     .Lwm_loop
.Lwm_done:
    cmpl    %ecx, %eax
    jge     .Lwm_ret
    movl    %ecx, %eax
.Lwm_ret:
    ret
    .size   wiggleMaxLength, .-wiggleMaxLength

    .section .note.GNU-stack,"",@progbits