# LeetCode 1743. Restore the Array From Adjacent Pairs
# int *restoreArray(int **adjacentPairs, int adjacentPairsSize,
#                   int *adjacentPairsColSize, int *returnSize)
# 每个值最多有两个相邻值。用两个数组记录每个值的前两个邻居，
# 找到只出现一次的端点，然后沿着邻接关系走完整条路径。
# 值域为 -100000..100000，统一加 100000 作为下标。
#
# System V AMD64 ABI:
#   rdi = adjacentPairs, esi = adjacentPairsSize,
#   rdx = adjacentPairsColSize, rcx = returnSize

    .text
    .globl  restoreArray
    .type   restoreArray, @function
restoreArray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12              # adjacentPairs
    movq    %rcx, %rbx              # returnSize
    leaq    rs_n1(%rip), %r8
    leaq    rs_n2(%rip), %r9
    leaq    rs_deg(%rip), %r10

    # 清零度数数组
    movq    %r10, %rdi
    xorl    %eax, %eax
    movl    $200005, %ecx
    cld
    rep stosl

    xorl    %ecx, %ecx
.Lra_build:
    cmpl    %esi, %ecx
    jge     .Lra_find_start
    movq    (%r12,%rcx,8), %r11
    movslq  (%r11), %rax            # u
    movslq  4(%r11), %rdx           # v
    leaq    100000(%rax), %rdi      # u 的下标
    leaq    100000(%rdx), %r11      # v 的下标

    # 把 v 加入 u 的邻接表
    movl    (%r10,%rdi,4), %r13d
    testl   %r13d, %r13d
    jnz     .Lra_u_second
    movl    %edx, (%r8,%rdi,4)
    jmp     .Lra_u_inc
.Lra_u_second:
    movl    %edx, (%r9,%rdi,4)
.Lra_u_inc:
    incl    (%r10,%rdi,4)

    # 把 u 加入 v 的邻接表
    movl    (%r10,%r11,4), %r13d
    testl   %r13d, %r13d
    jnz     .Lra_v_second
    movl    %eax, (%r8,%r11,4)
    jmp     .Lra_v_inc
.Lra_v_second:
    movl    %eax, (%r9,%r11,4)
.Lra_v_inc:
    incl    (%r10,%r11,4)

    incl    %ecx
    jmp     .Lra_build

.Lra_find_start:
    xorl    %eax, %eax
.Lra_fs_loop:
    cmpl    $200001, %eax
    jge     .Lra_none
    cmpl    $1, (%r10,%rax,4)
    je      .Lra_found
    incl    %eax
    jmp     .Lra_fs_loop

.Lra_found:
    subl    $100000, %eax           # 还原成实际值
    movslq  %eax, %rax
    leaq    rs_result(%rip), %r10
    movl    %eax, (%r10)
    movl    $1, %ecx
    movl    $0x80000000, %r11d      # prev（不可能出现的哨兵值）
    leal    1(%rsi), %edi           # n = pairs + 1
.Lra_trav:
    cmpl    %edi, %ecx
    jge     .Lra_done
    leaq    100000(%rax), %r13
    movl    (%r8,%r13,4), %edx
    cmpl    %r11d, %edx
    jne     .Lra_have_next
    movl    (%r9,%r13,4), %edx
.Lra_have_next:
    movl    %edx, (%r10,%rcx,4)
    movl    %eax, %r11d
    movslq  %edx, %rax
    incl    %ecx
    jmp     .Lra_trav

.Lra_done:
    movl    %edi, (%rbx)
    movq    %r10, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

.Lra_none:
    movl    $0, (%rbx)
    xorl    %eax, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   restoreArray, .-restoreArray

    .bss
    .align  4
rs_n1:
    .zero   800020
rs_n2:
    .zero   800020
rs_deg:
    .zero   800020
rs_result:
    .zero   400020

    .section .note.GNU-stack,"",@progbits