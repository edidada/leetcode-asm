# LeetCode 1394. Find Lucky Integer in an Array
# int findLucky(int *arr, int arrSize)
# 统计 1..500 每个值出现的次数，找出「次数等于值」的最大值，否则返回 -1。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  findLucky
    .type   findLucky, @function
findLucky:
    leaq    lucky_counts(%rip), %r8

    xorl    %eax, %eax              # 清零计数
.Lfl_zero:
    cmpl    $501, %eax
    jge     .Lfl_count_init
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lfl_zero

.Lfl_count_init:
    xorl    %ecx, %ecx
.Lfl_count:
    cmpl    %esi, %ecx
    jge     .Lfl_scan_init
    movl    (%rdi,%rcx,4), %eax
    cmpl    $1, %eax
    jl      .Lfl_count_next
    cmpl    $500, %eax
    jg      .Lfl_count_next
    incl    (%r8,%rax,4)
.Lfl_count_next:
    incl    %ecx
    jmp     .Lfl_count

.Lfl_scan_init:
    movl    $-1, %eax               # best = -1
    movl    $500, %ecx
.Lfl_scan:
    cmpl    $1, %ecx
    jl      .Lfl_done
    movl    (%r8,%rcx,4), %edx
    cmpl    %ecx, %edx
    jne     .Lfl_scan_next
    cmpl    %eax, %edx
    jle     .Lfl_scan_next
    movl    %edx, %eax
.Lfl_scan_next:
    decl    %ecx
    jmp     .Lfl_scan

.Lfl_done:
    ret
    .size   findLucky, .-findLucky

    .bss
    .align  4
lucky_counts:
    .zero   2004

    .section .note.GNU-stack,"",@progbits