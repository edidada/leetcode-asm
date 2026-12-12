# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1219. Path with Maximum Gold
    # int getMaximumGold(int** grid, int gridSize, int* gridColSize)
    #
    # 网格最大值 25，直接 DFS 回溯：进入格子把金子清零当访问标记，回溯时还原。
    .bss
    .balign 8
gmg_g:
    .zero 1 * 8
gmg_cs:
    .zero 1 * 8
gmg_n:
    .zero 1 * 4
    .text
    # edi = r, esi = c -> eax = 从该格出发能拿到的最大金子
gmg_dfs:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %ebx
    movl %esi, %ebp
    testl %ebx, %ebx
    js .Lgmg_dfszero
    cmpl gmg_n(%rip), %ebx
    jge .Lgmg_dfszero
    movq gmg_g(%rip), %r12
    movq gmg_cs(%rip), %rax
    movslq %ebx, %rcx
    movl (%rax,%rcx,4), %r13d
    testl %ebp, %ebp
    js .Lgmg_dfszero
    cmpl %r13d, %ebp
    jge .Lgmg_dfszero
    movq (%r12,%rcx,8), %r14
    movslq %ebp, %rdx
    movl (%r14,%rdx,4), %r15d
    testl %r15d, %r15d
    jz .Lgmg_dfszero
    movl $0, (%r14,%rdx,4)
    xorl %r12d, %r12d  # best
    # 上
    leal -1(%rbx), %edi
    movl %ebp, %esi
    call gmg_dfs
    cmpl %r12d, %eax
    jle .Lgmg_dfsd2
    movl %eax, %r12d
.Lgmg_dfsd2:
    # 下
    leal 1(%rbx), %edi
    movl %ebp, %esi
    call gmg_dfs
    cmpl %r12d, %eax
    jle .Lgmg_dfsd3
    movl %eax, %r12d
.Lgmg_dfsd3:
    # 左
    movl %ebx, %edi
    leal -1(%rbp), %esi
    call gmg_dfs
    cmpl %r12d, %eax
    jle .Lgmg_dfsd4
    movl %eax, %r12d
.Lgmg_dfsd4:
    # 右
    movl %ebx, %edi
    leal 1(%rbp), %esi
    call gmg_dfs
    cmpl %r12d, %eax
    jle .Lgmg_dfsd5
    movl %eax, %r12d
.Lgmg_dfsd5:
    # 还原
    movq gmg_g(%rip), %rax
    movslq %ebx, %rcx
    movq (%rax,%rcx,8), %r14
    movslq %ebp, %rdx
    movl %r15d, (%r14,%rdx,4)
    leal (%r12d,%r15d,1), %eax
    jmp .Lgmg_dfsret
.Lgmg_dfszero:
    xorl %eax, %eax
.Lgmg_dfsret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .globl getMaximumGold
getMaximumGold:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, gmg_g(%rip)
    movq %rdx, gmg_cs(%rip)  # gridColSize
    movl %esi, gmg_n(%rip)  # gridSize
    movl %esi, %r12d  # rows
    xorl %r13d, %r13d  # best
    xorl %ebx, %ebx
.LgetMaximumGoldr:
    cmpl %r12d, %ebx
    jge .LgetMaximumGoldrd
    xorl %ebp, %ebp
.LgetMaximumGoldc:
    movq gmg_cs(%rip), %rax
    movslq %ebx, %rcx
    cmpl (%rax,%rcx,4), %ebp
    jge .LgetMaximumGoldcd
    movl %ebx, %edi
    movl %ebp, %esi
    call gmg_dfs
    cmpl %r13d, %eax
    jle .LgetMaximumGoldcn
    movl %eax, %r13d
.LgetMaximumGoldcn:
    incl %ebp
    jmp .LgetMaximumGoldc
.LgetMaximumGoldcd:
    incl %ebx
    jmp .LgetMaximumGoldr
.LgetMaximumGoldrd:
    movl %r13d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

