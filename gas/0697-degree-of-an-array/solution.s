# LeetCode 697. Degree of an Array
# int findShortestSubArray(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 记录每个值的次数与首末位置，找度数最大的最短子数组

    .text
    .globl  findShortestSubArray
    .type   findShortestSubArray, @function
findShortestSubArray:
    leaq    degree_first(%rip), %r8
    leaq    degree_count(%rip), %r9
    leaq    degree_last(%rip), %r10
    xorl    %ecx, %ecx
.Ldsa_init:
    movl    $-1, (%r8,%rcx,4)
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    cmpl    $50000, %ecx
    jl      .Ldsa_init
    xorl    %ecx, %ecx
    xorl    %r11d, %r11d            # 最大度数
.Ldsa_scan:
    cmpl    %esi, %ecx
    jge     .Ldsa_find
    movl    (%rdi,%rcx,4), %eax
    incl    (%r9,%rax,4)
    cmpl    $-1, (%r8,%rax,4)
    jne     .Ldsa_have_first
    movl    %ecx, (%r8,%rax,4)      # 首次出现
.Ldsa_have_first:
    movl    %ecx, (%r10,%rax,4)     # 最后出现
    movl    (%r9,%rax,4), %edx
    cmpl    %r11d, %edx
    cmovg   %edx, %r11d
    incl    %ecx
    jmp     .Ldsa_scan
.Ldsa_find:
    xorl    %ecx, %ecx
    movl    $0x7FFFFFFF, %eax
.Ldsa_find_loop:
    cmpl    $50000, %ecx
    jge     .Ldsa_done
    cmpl    %r11d, (%r9,%rcx,4)
    jne     .Ldsa_next
    movl    (%r10,%rcx,4), %edx
    subl    (%r8,%rcx,4), %edx
    incl    %edx
    cmpl    %eax, %edx
    cmovl   %edx, %eax
.Ldsa_next:
    incl    %ecx
    jmp     .Ldsa_find_loop
.Ldsa_done:
    ret
    .size   findShortestSubArray, .-findShortestSubArray

    .bss
    .align  4
degree_first:
    .zero   200000
degree_count:
    .zero   200000
degree_last:
    .zero   200000

    .section .note.GNU-stack,"",@progbits