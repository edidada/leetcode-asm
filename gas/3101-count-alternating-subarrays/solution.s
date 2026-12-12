# LeetCode 3101. Count Alternating Subarrays
# long long countAlternatingSubarrays(int *nums, int numsSize)
# 相邻元素不相等时可以延长当前交替段，每个位置贡献当前段长个新子数组。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  countAlternatingSubarrays
    .type   countAlternatingSubarrays, @function
countAlternatingSubarrays:
    xorl    %eax, %eax              # 答案
    xorl    %ecx, %ecx              # 下标
    xorl    %edx, %edx              # 当前交替段长度
.Lcas_loop:
    cmpl    %esi, %ecx
    jge     .Lcas_done
    testl   %ecx, %ecx
    jz      .Lcas_new_run
    movl    (%rdi,%rcx,4), %r8d
    movl    -4(%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jne     .Lcas_extend
.Lcas_new_run:
    movl    $1, %edx
    jmp     .Lcas_add
.Lcas_extend:
    incl    %edx
.Lcas_add:
    addq    %rdx, %rax
    incl    %ecx
    jmp     .Lcas_loop
.Lcas_done:
    ret
    .size   countAlternatingSubarrays, .-countAlternatingSubarrays

    .section .note.GNU-stack,"",@progbits