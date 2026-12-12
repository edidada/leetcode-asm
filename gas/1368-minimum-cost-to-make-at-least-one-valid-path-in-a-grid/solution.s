# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1368. Minimum Cost to Make at Least One Valid Path in a Grid
    # int minCost(int** grid, int gridSize, int* gridColSize)
    #
    # 0-1 BFS：沿箭头方向走代价 0，改箭头代价 1，双端队列维护。
    .bss
    .balign 16
dist68:
    .zero 10005 * 4
dq68:
    .zero 65536 * 4
    .text
    .globl minCost
minCost:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d
    leaq dist68(%rip), %rdi
    movl $10005, %ecx
    movl $1073741823, %eax
    rep stosl
    leaq dist68(%rip), %rsi
    movl $0, (%rsi)
    leaq dq68(%rip), %rax
    movq %rax, 16(%rsp)
    movl $32768, %r9d
    movl $32768, %r10d
    movl $0, (%rax,%r9,4)
    incl %r10d
.LminCostloop:
    cmpl %r10d, %r9d
    je .LminCostdone
    movl %r9d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movslq (%r8,%rax,4), %rax
    incl %r9d
    movl (%rsi,%rax,4), %r11d
    xorl %edx, %edx
    movl %r13d, %ecx
    divl %ecx
    movl %eax, %r14d
    movl %edx, %r15d
    movq (%rbx,%r14,8), %rax
    movslq %r15d, %rcx
    movl (%rax,%rcx,4), %eax
    movl %eax, 8(%rsp)
    movl %r14d, %eax
    addl $0, %eax
    movl %r15d, %ecx
    addl $1, %ecx
    cmpl $0, %eax
    jl .LminCostmacro_NBR_1sk
    cmpl %r12d, %eax
    jge .LminCostmacro_NBR_1sk
    cmpl $0, %ecx
    jl .LminCostmacro_NBR_1sk
    cmpl %r13d, %ecx
    jge .LminCostmacro_NBR_1sk
    movl %eax, %edi
    imull %r13d, %edi
    addl %ecx, %edi
    movslq %edi, %rdi
    movl $1, %r8d
    cmpl $1, 8(%rsp)
    jne .LminCostmacro_NBR_1c1
    xorl %r8d, %r8d
.LminCostmacro_NBR_1c1:
    leal (%r11,%r8,1), %edx
    cmpl (%rsi,%rdi,4), %edx
    jge .LminCostmacro_NBR_1sk
    movl %edx, (%rsi,%rdi,4)
    testl %r8d, %r8d
    jnz .LminCostmacro_NBR_1bk
    decl %r9d
    movl %r9d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    jmp .LminCostmacro_NBR_1sk
.LminCostmacro_NBR_1bk:
    movl %r10d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    incl %r10d
.LminCostmacro_NBR_1sk:
    movl %r14d, %eax
    addl $0, %eax
    movl %r15d, %ecx
    addl $-1, %ecx
    cmpl $0, %eax
    jl .LminCostmacro_NBR_2sk
    cmpl %r12d, %eax
    jge .LminCostmacro_NBR_2sk
    cmpl $0, %ecx
    jl .LminCostmacro_NBR_2sk
    cmpl %r13d, %ecx
    jge .LminCostmacro_NBR_2sk
    movl %eax, %edi
    imull %r13d, %edi
    addl %ecx, %edi
    movslq %edi, %rdi
    movl $1, %r8d
    cmpl $2, 8(%rsp)
    jne .LminCostmacro_NBR_2c1
    xorl %r8d, %r8d
.LminCostmacro_NBR_2c1:
    leal (%r11,%r8,1), %edx
    cmpl (%rsi,%rdi,4), %edx
    jge .LminCostmacro_NBR_2sk
    movl %edx, (%rsi,%rdi,4)
    testl %r8d, %r8d
    jnz .LminCostmacro_NBR_2bk
    decl %r9d
    movl %r9d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    jmp .LminCostmacro_NBR_2sk
.LminCostmacro_NBR_2bk:
    movl %r10d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    incl %r10d
.LminCostmacro_NBR_2sk:
    movl %r14d, %eax
    addl $1, %eax
    movl %r15d, %ecx
    addl $0, %ecx
    cmpl $0, %eax
    jl .LminCostmacro_NBR_3sk
    cmpl %r12d, %eax
    jge .LminCostmacro_NBR_3sk
    cmpl $0, %ecx
    jl .LminCostmacro_NBR_3sk
    cmpl %r13d, %ecx
    jge .LminCostmacro_NBR_3sk
    movl %eax, %edi
    imull %r13d, %edi
    addl %ecx, %edi
    movslq %edi, %rdi
    movl $1, %r8d
    cmpl $3, 8(%rsp)
    jne .LminCostmacro_NBR_3c1
    xorl %r8d, %r8d
.LminCostmacro_NBR_3c1:
    leal (%r11,%r8,1), %edx
    cmpl (%rsi,%rdi,4), %edx
    jge .LminCostmacro_NBR_3sk
    movl %edx, (%rsi,%rdi,4)
    testl %r8d, %r8d
    jnz .LminCostmacro_NBR_3bk
    decl %r9d
    movl %r9d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    jmp .LminCostmacro_NBR_3sk
.LminCostmacro_NBR_3bk:
    movl %r10d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    incl %r10d
.LminCostmacro_NBR_3sk:
    movl %r14d, %eax
    addl $-1, %eax
    movl %r15d, %ecx
    addl $0, %ecx
    cmpl $0, %eax
    jl .LminCostmacro_NBR_4sk
    cmpl %r12d, %eax
    jge .LminCostmacro_NBR_4sk
    cmpl $0, %ecx
    jl .LminCostmacro_NBR_4sk
    cmpl %r13d, %ecx
    jge .LminCostmacro_NBR_4sk
    movl %eax, %edi
    imull %r13d, %edi
    addl %ecx, %edi
    movslq %edi, %rdi
    movl $1, %r8d
    cmpl $4, 8(%rsp)
    jne .LminCostmacro_NBR_4c1
    xorl %r8d, %r8d
.LminCostmacro_NBR_4c1:
    leal (%r11,%r8,1), %edx
    cmpl (%rsi,%rdi,4), %edx
    jge .LminCostmacro_NBR_4sk
    movl %edx, (%rsi,%rdi,4)
    testl %r8d, %r8d
    jnz .LminCostmacro_NBR_4bk
    decl %r9d
    movl %r9d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    jmp .LminCostmacro_NBR_4sk
.LminCostmacro_NBR_4bk:
    movl %r10d, %eax
    andl $65535, %eax
    movq 16(%rsp), %r8
    movl %edi, (%r8,%rax,4)
    incl %r10d
.LminCostmacro_NBR_4sk:
    jmp .LminCostloop
.LminCostdone:
    movl %r12d, %eax
    decl %eax
    imull %r13d, %eax
    addl %r13d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rsi,%rax,4), %eax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

