# LeetCode 1980. Find Unique Binary String
# char *findDifferentBinaryString(char **nums, int numsSize)
# 对角线构造：答案第 i 位取 nums[i][i] 的反码，保证与第 i 个串至少有一位不同。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  findDifferentBinaryString
    .type   findDifferentBinaryString, @function
findDifferentBinaryString:
    leaq    unique_binary_buffer(%rip), %r8
    xorl    %ecx, %ecx

.Lfu_loop:
    cmpl    %esi, %ecx
    jge     .Lfu_done
    movq    (%rdi,%rcx,8), %rax
    movb    (%rax,%rcx), %dl
    xorb    $1, %dl                 # '0' 与 '1' 互换
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    jmp     .Lfu_loop

.Lfu_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
    .size   findDifferentBinaryString, .-findDifferentBinaryString

    .bss
unique_binary_buffer:
    .zero   32

    .section .note.GNU-stack,"",@progbits