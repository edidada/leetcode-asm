# LeetCode 1387. Sort Integers by The Power Value
# int getKth(int lo, int hi, int k)
# 对 [lo, hi] 中每个数计算 Collatz 步数（power），
# 然后按 (power, 数值) 排序，返回第 k 小的数。
#
# System V AMD64 ABI: edi = lo, esi = hi, edx = k

    .text
    .globl  getKth
    .type   getKth, @function
getKth:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    leaq    power_values(%rip), %r8
    leaq    power_counts(%rip), %r9
    movl    %edi, %r10d             # 当前数值
    movl    %esi, %r11d             # hi
    movl    %edx, %r12d             # k
    xorl    %ecx, %ecx

.Lgk_compute:
    cmpl    %r11d, %r10d
    jg      .Lgk_compute_done
    movl    %r10d, (%r8,%rcx,4)

    movl    %r10d, %eax
    xorl    %edx, %edx              # 步数
.Lgk_collatz:
    cmpl    $1, %eax
    je      .Lgk_store_power
    incl    %edx
    testl   $1, %eax
    jz      .Lgk_even
    leal    1(%rax,%rax,2), %eax    # 3x + 1
    jmp     .Lgk_collatz
.Lgk_even:
    shrl    $1, %eax
    jmp     .Lgk_collatz

.Lgk_store_power:
    movl    %edx, (%r9,%rcx,4)
    incl    %ecx
    incl    %r10d
    jmp     .Lgk_compute

.Lgk_compute_done:
    movl    %ecx, %ebx              # 元素个数
    xorl    %edx, %edx              # 已选出的个数

.Lgk_select_outer:
    cmpl    %r12d, %edx
    jge     .Lgk_select_done
    movl    %edx, %r13d             # 当前最优下标
    leal    1(%rdx), %esi
.Lgk_select_inner:
    cmpl    %ebx, %esi
    jge     .Lgk_select_after
    movl    (%r9,%rsi,4), %eax
    movl    (%r9,%r13,4), %ecx
    cmpl    %ecx, %eax
    jl      .Lgk_better
    jg      .Lgk_select_next
    movl    (%r8,%rsi,4), %eax
    cmpl    (%r8,%r13,4), %eax
    jge     .Lgk_select_next
.Lgk_better:
    movl    %esi, %r13d
.Lgk_select_next:
    incl    %esi
    jmp     .Lgk_select_inner

.Lgk_select_after:
    cmpl    %edx, %r13d
    je      .Lgk_select_next_i
    movl    (%r8,%rdx,4), %eax
    movl    (%r8,%r13,4), %ecx
    movl    %ecx, (%r8,%rdx,4)
    movl    %eax, (%r8,%r13,4)
    movl    (%r9,%rdx,4), %eax
    movl    (%r9,%r13,4), %ecx
    movl    %ecx, (%r9,%rdx,4)
    movl    %eax, (%r9,%r13,4)
.Lgk_select_next_i:
    incl    %edx
    jmp     .Lgk_select_outer

.Lgk_select_done:
    movl    -4(%r8,%r12,4), %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   getKth, .-getKth

    .bss
    .align  4
power_values:
    .zero   4096
power_counts:
    .zero   4096

    .section .note.GNU-stack,"",@progbits