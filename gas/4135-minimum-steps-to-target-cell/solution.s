# LeetCode 4135. Minimum Steps to Target Cell
# int minStepsToTarget(int **grid, int gridSize, int *gridColSize,
#                      int *target, int targetSize)
#
# 每个格子用 4 位掩码表示开放方向（1 上 2 右 4 下 8 左），相邻格子的公共边状态一致。
# 从网格外部穿过「朝外的开放方向」进入边界格子算 1 步，之后每移动一步算 1 步，
# 于是把所有可作为入口的边界格子当作距离 1 的多源起点做 BFS。
#
# System V AMD64 ABI: rdi = grid, esi = m, rdx = gridColSize, rcx = target
# GAS (AT&T syntax)

    .text

# 尝试把相邻格 %eax 入队（距离 %r15d）
    .macro TRY_RELAX
    movslq  %eax, %rcx
    leaq    dist(%rip), %rdi
    cmpl    $-1, (%rdi,%rcx,4)
    jne     9f
    movl    %r15d, (%rdi,%rcx,4)
    leaq    queue(%rip), %rdi
    movslq  %r8d, %rdx
    movl    %eax, (%rdi,%rdx,4)
    incl    %r8d
9:
    .endm

    .globl  minStepsToTarget
    .type   minStepsToTarget, @function
minStepsToTarget:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movq    %rdi, %rbx              # grid
    movl    %esi, %r12d             # m
    movl    (%rdx), %r13d           # n
    movl    (%rcx), %r14d           # tr
    movl    4(%rcx), %r15d          # tc

    movl    %r14d, %eax
    imull   %r13d, %eax
    addl    %r15d, %eax
    movl    %eax, (%rsp)            # 目标格下标

    # dist 全部置 -1
    leaq    dist(%rip), %rdi
    movl    %r12d, %ecx
    imull   %r13d, %ecx
    xorl    %eax, %eax
.Las_clear:
    cmpl    %ecx, %eax
    jge     .Las_clear_done
    movl    $-1, (%rdi,%rax,4)
    incl    %eax
    jmp     .Las_clear
.Las_clear_done:

    # 收集入口：边界上带朝外开放方向的格子，距离为 1
    xorl    %r8d, %r8d              # tail
    xorl    %r10d, %r10d            # r
.Las_seed_r:
    cmpl    %r12d, %r10d
    jge     .Las_seed_done
    xorl    %r11d, %r11d            # c
.Las_seed_c:
    cmpl    %r13d, %r11d
    jge     .Las_seed_next_row
    movslq  %r10d, %rax
    movq    (%rbx,%rax,8), %rax
    movslq  %r11d, %rcx
    movl    (%rax,%rcx,4), %r14d    # v = grid[r][c]

    testl   %r10d, %r10d
    jnz     .Las_seed_right
    testl   $1, %r14d
    jnz     .Las_seed_hit
.Las_seed_right:
    leal    -1(%r13), %eax
    cmpl    %eax, %r11d
    jne     .Las_seed_down
    testl   $2, %r14d
    jnz     .Las_seed_hit
.Las_seed_down:
    leal    -1(%r12), %eax
    cmpl    %eax, %r10d
    jne     .Las_seed_left
    testl   $4, %r14d
    jnz     .Las_seed_hit
.Las_seed_left:
    testl   %r11d, %r11d
    jnz     .Las_seed_continue
    testl   $8, %r14d
    jz      .Las_seed_continue
.Las_seed_hit:
    movl    %r10d, %eax
    imull   %r13d, %eax
    addl    %r11d, %eax             # idx = r * n + c
    movslq  %eax, %rcx
    leaq    dist(%rip), %rsi
    movl    $1, (%rsi,%rcx,4)
    leaq    queue(%rip), %rdi
    movslq  %r8d, %rax
    movl    %ecx, (%rdi,%rax,4)
    incl    %r8d
.Las_seed_continue:
    incl    %r11d
    jmp     .Las_seed_c
.Las_seed_next_row:
    incl    %r10d
    jmp     .Las_seed_r
.Las_seed_done:

    # 多源 BFS
    xorl    %r9d, %r9d              # head
.Las_bfs:
    cmpl    %r8d, %r9d
    jge     .Las_bfs_done
    leaq    queue(%rip), %rdi
    movslq  %r9d, %rax
    movl    (%rdi,%rax,4), %ebp     # idx
    leaq    dist(%rip), %rsi
    movslq  %ebp, %rcx
    movl    (%rsi,%rcx,4), %edx     # d
    leal    1(%rdx), %r15d          # d + 1

    movl    %ebp, %eax
    xorl    %edx, %edx
    divl    %r13d
    movl    %eax, %r10d             # r
    movl    %edx, %r11d             # c

    movslq  %r10d, %rax
    movq    (%rbx,%rax,8), %rax
    movslq  %r11d, %rcx
    movl    (%rax,%rcx,4), %r14d    # v

    testl   $1, %r14d
    jz      .Las_go_down
    testl   %r10d, %r10d
    jz      .Las_go_down
    movl    %ebp, %eax
    subl    %r13d, %eax
    TRY_RELAX
.Las_go_down:
    testl   $4, %r14d
    jz      .Las_go_left
    leal    -1(%r12), %eax
    cmpl    %eax, %r10d
    jge     .Las_go_left
    movl    %ebp, %eax
    addl    %r13d, %eax
    TRY_RELAX
.Las_go_left:
    testl   $8, %r14d
    jz      .Las_go_right
    testl   %r11d, %r11d
    jz      .Las_go_right
    movl    %ebp, %eax
    decl    %eax
    TRY_RELAX
.Las_go_right:
    testl   $2, %r14d
    jz      .Las_bfs_next
    leal    -1(%r13), %eax
    cmpl    %eax, %r11d
    jge     .Las_bfs_next
    movl    %ebp, %eax
    incl    %eax
    TRY_RELAX
.Las_bfs_next:
    incl    %r9d
    jmp     .Las_bfs
.Las_bfs_done:
    leaq    dist(%rip), %rsi
    movslq  (%rsp), %rcx
    movl    (%rsi,%rcx,4), %eax

    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
dist:
    .zero   400000
queue:
    .zero   400000

    .section .note.GNU-stack,"",@progbits
