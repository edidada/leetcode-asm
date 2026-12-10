# LeetCode 1936. Add Minimum Number of Rungs
# int addRungs(int *rungs, int rungsSize, int dist)
# 从 0 出发依次经过每个横档，相邻两档间距为 gap。若 gap 大于 dist，
# 需要额外添加 ceil(gap / dist) - 1 = (gap - 1) / dist 个横档。
#
# System V AMD64 ABI: rdi = rungs, esi = rungsSize, edx = dist, 返回值 eax

    .text
    .globl  addRungs
    .type   addRungs, @function
addRungs:
    movslq  %edx, %r10              # dist
    xorl    %r8d, %r8d              # 上一个横档位置
    xorl    %r9d, %r9d              # 需要添加的横档数
    xorl    %ecx, %ecx
.Lar_loop:
    cmpl    %esi, %ecx
    jge     .Lar_done
    movslq  (%rdi,%rcx,4), %rax
    subq    %r8, %rax               # gap
    cmpq    %r10, %rax
    jle     .Lar_next
    decq    %rax
    xorl    %edx, %edx
    divq    %r10
    addq    %rax, %r9
.Lar_next:
    movslq  (%rdi,%rcx,4), %r8
    incl    %ecx
    jmp     .Lar_loop
.Lar_done:
    movl    %r9d, %eax
    ret
    .size   addRungs, .-addRungs

    .section .note.GNU-stack,"",@progbits