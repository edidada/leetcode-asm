# LeetCode 3095. Shortest Subarray With OR at Least K I
# int minimumSubarrayLength(int *nums, int numsSize, int k)
# 枚举左端点并向右累 OR，第一次达到 k 时更新最短长度。O(n^2)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  minimumSubarrayLength
    .type   minimumSubarrayLength, @function
minimumSubarrayLength:
    testl   %edx, %edx
    jz      .Lmsl_one               # k = 0 时单个元素即可
    movl    $0x7fffffff, %r8d       # 最短长度
    xorl    %ecx, %ecx              # 左端点 i
.Lmsl_outer:
    cmpl    %esi, %ecx
    jge     .Lmsl_done
    xorl    %r9d, %r9d              # 当前 OR
    movl    %ecx, %r10d             # 右端点 j
.Lmsl_inner:
    cmpl    %esi, %r10d
    jge     .Lmsl_next_i
    movl    (%rdi,%r10,4), %eax
    orl     %eax, %r9d
    movl    %r10d, %eax
    subl    %ecx, %eax
    incl    %eax                    # 子数组长度
    cmpl    %edx, %r9d
    jl      .Lmsl_next_j
    cmpl    %r8d, %eax
    jge     .Lmsl_next_j
    movl    %eax, %r8d
    jmp     .Lmsl_next_i            # 再向右只会更长
.Lmsl_next_j:
    incl    %r10d
    jmp     .Lmsl_inner
.Lmsl_next_i:
    incl    %ecx
    jmp     .Lmsl_outer
.Lmsl_done:
    cmpl    $0x7fffffff, %r8d
    je      .Lmsl_none
    movl    %r8d, %eax
    ret
.Lmsl_none:
    movl    $-1, %eax
    ret
.Lmsl_one:
    movl    $1, %eax
    ret
    .size   minimumSubarrayLength, .-minimumSubarrayLength

    .section .note.GNU-stack,"",@progbits