# LeetCode 2367. Number of Arithmetic Triplets
# int arithmeticTriplets(int *nums, int numsSize, int diff)
# 枚举 i < j < k，检查 nums[j] - nums[i] == diff 且 nums[k] - nums[j] == diff。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = diff

    .text
    .globl  arithmeticTriplets
    .type   arithmeticTriplets, @function
arithmeticTriplets:
    movl    %edx, %r11d             # diff
    xorl    %eax, %eax              # 计数
    xorl    %ecx, %ecx              # i
.Lat_outer:
    leal    1(%rcx), %r8d           # j
.Lat_middle:
    cmpl    %esi, %r8d
    jge     .Lat_next_i
    movl    (%rdi,%r8,4), %r10d
    subl    (%rdi,%rcx,4), %r10d
    cmpl    %r11d, %r10d
    jne     .Lat_next_j

    leal    1(%r8), %r9d            # k
.Lat_inner:
    cmpl    %esi, %r9d
    jge     .Lat_next_j
    movl    (%rdi,%r9,4), %r10d
    subl    (%rdi,%r8,4), %r10d
    cmpl    %r11d, %r10d
    jne     .Lat_next_k
    incl    %eax
.Lat_next_k:
    incl    %r9d
    jmp     .Lat_inner

.Lat_next_j:
    incl    %r8d
    jmp     .Lat_middle
.Lat_next_i:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lat_outer
    ret
    .size   arithmeticTriplets, .-arithmeticTriplets

    .section .note.GNU-stack,"",@progbits