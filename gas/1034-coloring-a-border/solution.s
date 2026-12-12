# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1034. Coloring A Border
    # int** colorBorder(int** grid, int gridSize, int* gridColSize, int row, int col,
    #                   int color, int* returnSize, int** returnColumnSizes)
    #
    # 先拷贝一份结果矩阵，再用「反复传播」求出 (row,col) 所在的同值连通块，
    # 最后把连通块里贴边或四邻不同值的格子染成 color。
    .section .rodata
    .balign 4
cb_dr:
    .long 0, 0, 1, -1
cb_dc:
    .long 1, -1, 0, 0
    .bss
    .balign 4
cb_vis:
    .zero 10404 * 1
    .text
    .globl colorBorder
colorBorder:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %rbx
    movl %esi, %ebp
    movl (%rdx), %r12d
    movl %ecx, %r13d
    movl %r8d, %r14d
    movl %r9d, %r15d
    movq 112(%rsp), %rax
    movq %rax, (%rsp)
    movq 120(%rsp), %rax
    movq %rax, 8(%rsp)
    movslq %r13d, %rax
    movq (%rbx,%rax,8), %rsi
    movslq %r14d, %rcx
    movl (%rsi,%rcx,4), %eax
    movl %eax, 40(%rsp)
    movslq %ebp, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, 16(%rsp)
    movslq %ebp, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, 24(%rsp)
    movl %ebp, %eax
    imull %r12d, %eax
    movslq %eax, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, 32(%rsp)
    xorl %r8d, %r8d
.LcolorBordercp:
    cmpl %ebp, %r8d
    jge .LcolorBordercpd
    movl %r8d, %eax
    imull %r12d, %eax
    movslq %eax, %rax
    movq 32(%rsp), %r9
    leaq (%r9,%rax,4), %r9
    movq 16(%rsp), %r10
    movslq %r8d, %rcx
    movq %r9, (%r10,%rcx,8)
    movq 24(%rsp), %r10
    movl %r12d, (%r10,%rcx,4)
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %ecx, %ecx
.LcolorBordercc:
    cmpl %r12d, %ecx
    jge .LcolorBorderccd
    movl (%rsi,%rcx,4), %edx
    movl %edx, (%r9,%rcx,4)
    incl %ecx
    jmp .LcolorBordercc
.LcolorBorderccd:
    incl %r8d
    jmp .LcolorBordercp
.LcolorBordercpd:
    leaq cb_vis(%rip), %rdi
    xorl %eax, %eax
    movl %ebp, %ecx
    imull %r12d, %ecx
    rep stosb
    movl %r13d, %eax
    imull %r12d, %eax
    addl %r14d, %eax
    leaq cb_vis(%rip), %r10
    movslq %eax, %rdx
    movb $1, (%r10,%rdx,1)
.LcolorBorderfill:
    xorl %r11d, %r11d
    xorl %r8d, %r8d
.LcolorBorderfrow:
    cmpl %ebp, %r8d
    jge .LcolorBorderfrowd
    xorl %r9d, %r9d
.LcolorBorderfcol:
    cmpl %r12d, %r9d
    jge .LcolorBorderfcold
    movl %r8d, %eax
    imull %r12d, %eax
    addl %r9d, %eax
    movslq %eax, %rdx
    leaq cb_vis(%rip), %r10
    cmpb $0, (%r10,%rdx,1)
    jne .LcolorBorderfnext
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    movslq %r9d, %rcx
    movl (%rsi,%rcx,4), %esi
    cmpl 40(%rsp), %esi
    jne .LcolorBorderfnext
    testl %r9d, %r9d
    jz .LcolorBordernl
    movl %edx, %eax
    decl %eax
    cmpb $0, (%r10,%rax,1)
    jne .LcolorBorderhit
.LcolorBordernl:
    movl %r9d, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LcolorBordernr
    movl %edx, %eax
    incl %eax
    cmpb $0, (%r10,%rax,1)
    jne .LcolorBorderhit
.LcolorBordernr:
    testl %r8d, %r8d
    jz .LcolorBordernu
    movl %edx, %eax
    subl %r12d, %eax
    cmpb $0, (%r10,%rax,1)
    jne .LcolorBorderhit
.LcolorBordernu:
    movl %r8d, %eax
    incl %eax
    cmpl %ebp, %eax
    jge .LcolorBorderfnext
    movl %edx, %eax
    addl %r12d, %eax
    cmpb $0, (%r10,%rax,1)
    je .LcolorBorderfnext
.LcolorBorderhit:
    movb $1, (%r10,%rdx,1)
    movl $1, %r11d
.LcolorBorderfnext:
    incl %r9d
    jmp .LcolorBorderfcol
.LcolorBorderfcold:
    incl %r8d
    jmp .LcolorBorderfrow
.LcolorBorderfrowd:
    testl %r11d, %r11d
    jnz .LcolorBorderfill
    xorl %r8d, %r8d
.LcolorBordercrow:
    cmpl %ebp, %r8d
    jge .LcolorBordercrowd
    xorl %r9d, %r9d
.LcolorBorderccol:
    cmpl %r12d, %r9d
    jge .LcolorBorderccold
    movl %r8d, %eax
    imull %r12d, %eax
    addl %r9d, %eax
    movslq %eax, %rdx
    leaq cb_vis(%rip), %r10
    cmpb $0, (%r10,%rdx,1)
    je .LcolorBordercnext
    xorl %ecx, %ecx
.LcolorBordernb:
    cmpl $4, %ecx
    jge .LcolorBordercnext
    leaq cb_dr(%rip), %rax
    movslq %ecx, %rdx
    movl (%rax,%rdx,4), %r11d
    addl %r8d, %r11d
    leaq cb_dc(%rip), %rax
    movl (%rax,%rdx,4), %edx
    addl %r9d, %edx
    testl %r11d, %r11d
    js .LcolorBorderborder
    cmpl %ebp, %r11d
    jge .LcolorBorderborder
    testl %edx, %edx
    js .LcolorBorderborder
    cmpl %r12d, %edx
    jge .LcolorBorderborder
    movslq %r11d, %rax
    movq (%rbx,%rax,8), %rsi
    movslq %edx, %rax
    movl (%rsi,%rax,4), %esi
    cmpl 40(%rsp), %esi
    jne .LcolorBorderborder
    incl %ecx
    jmp .LcolorBordernb
.LcolorBorderborder:
    movq 16(%rsp), %rax
    movslq %r8d, %rcx
    movq (%rax,%rcx,8), %rax
    movslq %r9d, %rcx
    movl %r15d, (%rax,%rcx,4)
.LcolorBordercnext:
    incl %r9d
    jmp .LcolorBorderccol
.LcolorBorderccold:
    incl %r8d
    jmp .LcolorBordercrow
.LcolorBordercrowd:
    movq (%rsp), %rax
    movl %ebp, (%rax)
    movq 8(%rsp), %rax
    movq 24(%rsp), %rdx
    movq %rdx, (%rax)
    movq 16(%rsp), %rax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

