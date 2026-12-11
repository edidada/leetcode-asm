# LeetCode 2348. Number of Zero-Filled Subarrays
# long long zeroFilledSubarray(int *nums, int numsSize)
# 对每段连续零，长度 L 的段贡献 L * (L + 1) / 2 个子数组。
# 扫描时维护当前零段长度 run，每遇到一个零就把 run 累加到答案
# （等价于 sum(run)）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  zeroFilledSubarray
    .type   zeroFilledSubarray, @function
zeroFilledSubarray:
    xorl    %eax, %eax              # total count
    xorl    %ecx, %ecx              # index
    xorl    %edx, %edx              # current run of zeros
.Lzf_loop:
    cmpl    %esi, %ecx
    jge     .Lzf_done
    cmpl    $0, (%rdi,%rcx,4)
    jne     .Lzf_reset
    incl    %edx
    addq    %rdx, %rax
    jmp     .Lzf_next
.Lzf_reset:
    xorl    %edx, %edx
.Lzf_next:
    incl    %ecx
    jmp     .Lzf_loop
.Lzf_done:
    ret
    .size   zeroFilledSubarray, .-zeroFilledSubarray

    .section .note.GNU-stack,"",@progbits