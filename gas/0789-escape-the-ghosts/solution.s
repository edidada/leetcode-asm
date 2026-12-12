# LeetCode 789. Escape The Ghosts
# int escapeGhosts(int **ghosts, int ghostsSize, int *ghostsColSize,
#                  int *target, int targetSize)
#
# 你在原点，到目标曼哈顿距离为 |tx|+|ty|；任何幽灵距离不大于该值即被拦截。
#
# System V AMD64 ABI: rdi = ghosts, esi = ghostsSize, rdx = ghostsColSize,
#                     rcx = target, r8d = targetSize

    .text
    .globl  escapeGhosts
    .type   escapeGhosts, @function
escapeGhosts:
    movl    %esi, %r11d             # 幽灵数量
    movl    (%rdx), %r8d
    movl    %r8d, %r9d
    sarl    $31, %r9d
    xorl    %r9d, %r8d
    subl    %r9d, %r8d              # |tx|
    movl    4(%rdx), %r10d
    movl    %r10d, %r9d
    sarl    $31, %r9d
    xorl    %r9d, %r10d
    subl    %r9d, %r10d             # |ty|
    addl    %r10d, %r8d             # 我的距离 -> r8d

    xorl    %ecx, %ecx
.Leg_loop:
    cmpl    %r11d, %ecx
    jge     .Leg_yes
    movslq  %ecx, %rax
    movq    (%rdi,%rax,8), %rsi
    movl    (%rsi), %eax
    subl    (%rdx), %eax
    movl    %eax, %r9d
    sarl    $31, %r9d
    xorl    %r9d, %eax
    subl    %r9d, %eax
    movl    4(%rsi), %r10d
    subl    4(%rdx), %r10d
    movl    %r10d, %r9d
    sarl    $31, %r9d
    xorl    %r9d, %r10d
    subl    %r9d, %r10d
    addl    %r10d, %eax
    cmpl    %r8d, %eax
    jle     .Leg_no
    incl    %ecx
    jmp     .Leg_loop
.Leg_yes:
    movl    $1, %eax
    ret
.Leg_no:
    xorl    %eax, %eax
    ret
    .size   escapeGhosts, .-escapeGhosts

    .section .note.GNU-stack,"",@progbits
