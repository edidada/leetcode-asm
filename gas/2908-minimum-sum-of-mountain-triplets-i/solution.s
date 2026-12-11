# LeetCode 2908. Minimum Sum of Mountain Triplets I
# int minimumSumMountain(int *nums, int numsSize)
# 暴力枚举 i < j < k，要求 nums[i] < nums[j] 且 nums[k] < nums[j]，
# 取 nums[i] + nums[j] + nums[k] 的最小值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minimumSumMountain
    .type   minimumSumMountain, @function
minimumSumMountain:
    movl    $0x7fffffff, %eax       # 最小和
    movl    $1, %ecx                # i
.Lmsm_outer:
    leal    -2(%rsi), %edx
    cmpl    %edx, %ecx
    jge     .Lmsm_done
    movl    %ecx, %r8d
    incl    %r8d                    # j
.Lmsm_middle:
    leal    -1(%rsi), %edx
    cmpl    %edx, %r8d
    jge     .Lmsm_next_i
    movl    (%rdi,%rcx,4), %r9d
    cmpl    (%rdi,%r8,4), %r9d
    jge     .Lmsm_next_j            # 需要 nums[i] < nums[j]
    movl    %r8d, %r10d
    incl    %r10d                   # k
.Lmsm_inner:
    cmpl    %esi, %r10d
    jge     .Lmsm_next_j
    movl    (%rdi,%r10,4), %r11d
    cmpl    (%rdi,%r8,4), %r11d
    jge     .Lmsm_next_k            # 需要 nums[k] < nums[j]
    movl    (%rdi,%rcx,4), %edx
    addl    (%rdi,%r8,4), %edx
    addl    %r11d, %edx
    cmpl    %eax, %edx
    jge     .Lmsm_next_k
    movl    %edx, %eax
.Lmsm_next_k:
    incl    %r10d
    jmp     .Lmsm_inner
.Lmsm_next_j:
    incl    %r8d
    jmp     .Lmsm_middle
.Lmsm_next_i:
    incl    %ecx
    jmp     .Lmsm_outer

.Lmsm_done:
    cmpl    $0x7fffffff, %eax
    jne     .Lmsm_ret
    movl    $-1, %eax
.Lmsm_ret:
    ret
    .size   minimumSumMountain, .-minimumSumMountain

    .section .note.GNU-stack,"",@progbits