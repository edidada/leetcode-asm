# LeetCode 2640. Find the Score of All Prefixes of an Array
# long long *findPrefixScore(int *nums, int numsSize, int *returnSize)
# 维护前缀最大值 mx，score[i] = score[i-1] + nums[i] + mx。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  findPrefixScore
    .type   findPrefixScore, @function
findPrefixScore:
    movl    %esi, (%rdx)
    leaq    fp_res(%rip), %rax
    testl   %esi, %esi
    jle     .Lfp_done

    xorl    %ecx, %ecx
    movl    (%rdi), %r8d            # mx
    xorl    %r9d, %r9d              # 累计得分（64 位）

.Lfp_loop:
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r8d, %r10d
    jle     .Lfp_no_max
    movl    %r10d, %r8d
.Lfp_no_max:
    movslq  %r10d, %r11
    movslq  %r8d, %rdx
    addq    %rdx, %r11
    addq    %r11, %r9
    movq    %r9, (%rax,%rcx,8)
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lfp_loop

.Lfp_done:
    ret
    .size   findPrefixScore, .-findPrefixScore

    .bss
    .align  8
fp_res:
    .zero   800008

    .section .note.GNU-stack,"",@progbits