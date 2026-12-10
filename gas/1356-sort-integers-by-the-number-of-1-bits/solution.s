# LeetCode 1356. Sort Integers by The Number of 1 Bits
# int *sortByBits(int *arr, int arrSize, int *returnSize)
# 先复制数组并统计每个数的二进制中 1 的个数，再按 (1 的个数, 数值) 升序排序。
# 使用选择排序，结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = returnSize

    .text
    .globl  sortByBits
    .type   sortByBits, @function
sortByBits:
    pushq   %rbx
    movq    %rdx, %rbx              # returnSize
    leaq    sort_bits_values(%rip), %r8
    leaq    sort_bits_counts(%rip), %r9

    xorl    %ecx, %ecx
.Lsb_copy:
    cmpl    %esi, %ecx
    jge     .Lsb_sort_start
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)

    xorl    %edx, %edx
.Lsb_pc:
    testl   %eax, %eax
    jz      .Lsb_pc_done
    movl    %eax, %r10d
    andl    $1, %r10d
    addl    %r10d, %edx
    shrl    $1, %eax
    jmp     .Lsb_pc
.Lsb_pc_done:
    movl    %edx, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lsb_copy

.Lsb_sort_start:
    xorl    %ecx, %ecx
.Lsb_outer:
    cmpl    %esi, %ecx
    jge     .Lsb_done
    movl    %ecx, %r10d             # 当前最优下标
    leal    1(%rcx), %r11d
.Lsb_inner:
    cmpl    %esi, %r11d
    jge     .Lsb_after
    movl    (%r9,%r11,4), %eax
    movl    (%r9,%r10,4), %edx
    cmpl    %edx, %eax
    jl      .Lsb_better
    jg      .Lsb_next_j
    movl    (%r8,%r11,4), %eax
    cmpl    (%r8,%r10,4), %eax
    jge     .Lsb_next_j
.Lsb_better:
    movl    %r11d, %r10d
.Lsb_next_j:
    incl    %r11d
    jmp     .Lsb_inner

.Lsb_after:
    cmpl    %ecx, %r10d
    je      .Lsb_next_i
    movl    (%r8,%rcx,4), %eax
    movl    (%r8,%r10,4), %edx
    movl    %edx, (%r8,%rcx,4)
    movl    %eax, (%r8,%r10,4)
    movl    (%r9,%rcx,4), %eax
    movl    (%r9,%r10,4), %edx
    movl    %edx, (%r9,%rcx,4)
    movl    %eax, (%r9,%r10,4)
.Lsb_next_i:
    incl    %ecx
    jmp     .Lsb_outer

.Lsb_done:
    movl    %esi, (%rbx)
    movq    %r8, %rax
    popq    %rbx
    ret
    .size   sortByBits, .-sortByBits

    .bss
    .align  4
sort_bits_values:
    .zero   2048
sort_bits_counts:
    .zero   2048

    .section .note.GNU-stack,"",@progbits