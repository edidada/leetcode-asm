# LeetCode 2658. Maximum Number of Fish in a Grid
# int findMaxFish(int **grid, int gridSize, int *gridColSize)
# 显式栈 DFS 洪水填充；每块连通水域的鱼数求和，取最大值。
# 位置编码为 r * 1024 + c，避免除法。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  findMaxFish
    .type   findMaxFish, @function
findMaxFish:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # grid
    movl    %esi, %r13d             # rows
    movq    %rdx, %r14              # gridColSize
    xorl    %r15d, %r15d            # best
    leaq    mf_stack(%rip), %rbx

    xorl    %r8d, %r8d              # i
.Lmf_row:
    cmpl    %r13d, %r8d
    jge     .Lmf_done
    movl    (%r14,%r8,4), %r11d     # cols
    xorl    %r9d, %r9d              # j
.Lmf_col:
    cmpl    %r11d, %r9d
    jge     .Lmf_next_row
    movq    (%r12,%r8,8), %rax
    cmpl    $0, (%rax,%r9,4)
    je      .Lmf_next_col

    # 以 (i, j) 为起点做 DFS
    movl    %r8d, %eax
    shll    $10, %eax
    addl    %r9d, %eax
    movl    %eax, (%rbx)
    movl    $1, %ebp                # 栈顶
    xorl    %r10d, %r10d            # 鱼数

.Lmf_flood:
    testl   %ebp, %ebp
    jz      .Lmf_flood_done
    decl    %ebp
    movl    (%rbx,%rbp,4), %eax
    movl    %eax, %ecx
    shrl    $10, %ecx               # r
    movl    %eax, %edx
    andl    $1023, %edx             # c

    movq    (%r12,%rcx,8), %rdi
    movl    (%rdi,%rdx,4), %esi
    testl   %esi, %esi
    jz      .Lmf_flood
    movl    $0, (%rdi,%rdx,4)
    addl    %esi, %r10d

    # 上
    testl   %ecx, %ecx
    jz      .Lmf_no_up
    leal    -1(%rcx), %eax
    movq    (%r12,%rax,8), %rdi
    cmpl    $0, (%rdi,%rdx,4)
    je      .Lmf_no_up
    shll    $10, %eax
    addl    %edx, %eax
    movl    %eax, (%rbx,%rbp,4)
    incl    %ebp
.Lmf_no_up:
    # 下
    leal    1(%rcx), %eax
    cmpl    %r13d, %eax
    jge     .Lmf_no_down
    movq    (%r12,%rax,8), %rdi
    cmpl    $0, (%rdi,%rdx,4)
    je      .Lmf_no_down
    shll    $10, %eax
    addl    %edx, %eax
    movl    %eax, (%rbx,%rbp,4)
    incl    %ebp
.Lmf_no_down:
    # 左
    testl   %edx, %edx
    jz      .Lmf_no_left
    leal    -1(%rdx), %eax
    movq    (%r12,%rcx,8), %rdi
    cmpl    $0, (%rdi,%rax,4)
    je      .Lmf_no_left
    movl    %ecx, %edi
    shll    $10, %edi
    addl    %eax, %edi
    movl    %edi, (%rbx,%rbp,4)
    incl    %ebp
.Lmf_no_left:
    # 右
    movl    %edx, %eax
    incl    %eax
    movl    (%r14,%rcx,4), %edi
    cmpl    %edi, %eax
    jge     .Lmf_no_right
    movq    (%r12,%rcx,8), %rdi
    cmpl    $0, (%rdi,%rax,4)
    je      .Lmf_no_right
    movl    %ecx, %edi
    shll    $10, %edi
    addl    %eax, %edi
    movl    %edi, (%rbx,%rbp,4)
    incl    %ebp
.Lmf_no_right:
    jmp     .Lmf_flood

.Lmf_flood_done:
    cmpl    %r15d, %r10d
    jle     .Lmf_next_col
    movl    %r10d, %r15d

.Lmf_next_col:
    incl    %r9d
    jmp     .Lmf_col

.Lmf_next_row:
    incl    %r8d
    jmp     .Lmf_row

.Lmf_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findMaxFish, .-findMaxFish

    .bss
    .align  4
mf_stack:
    .zero   16384

    .section .note.GNU-stack,"",@progbits