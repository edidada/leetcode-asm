# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1260. Shift 2D Grid
    # int** shiftGrid(int** grid, int gridSize, int* gridColSize, int k,
    #                 int* returnSize, int** returnColumnSizes)
    #
    # 整体右移 k 位等价于把二维网格拉平成一维后循环右移 k 位（行尾元素绕到下一行行首）。
    .text
    .globl shiftGrid
shiftGrid:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, 8(%rsp)  # P = rows*cols
    movl %ecx, %eax  # k
    xorl %edx, %edx
    divl 8(%rsp)
    movl %edx, %r14d  # k % P
    movq %r8, 32(%rsp)  # returnSize
    movq %r9, 40(%rsp)  # returnColumnSizes
    movl %r12d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, 24(%rsp)
    movq 40(%rsp), %rdx
    movq %rax, (%rdx)
    xorl %edx, %edx
.LshiftGridfrcs:
    cmpl %r12d, %edx
    jge .LshiftGridmkres
    movl %r13d, (%rax,%rdx,4)
    incl %edx
    jmp .LshiftGridfrcs
.LshiftGridmkres:
    movl %r12d, %edi
    shll $3, %edi
    call malloc@PLT
    movq %rax, %r15
    movq 32(%rsp), %rdx
    movl %r12d, (%rdx)
    xorl %ebp, %ebp
.LshiftGridrow:
    cmpl %r12d, %ebp
    jge .LshiftGriddone
    movl %r13d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, (%r15,%rbp,8)
    movl %ebp, %r11d
    imull %r13d, %r11d  # base = r*cols
    xorl %r10d, %r10d
.LshiftGridcol:
    cmpl %r13d, %r10d
    jge .LshiftGridrown
    movl %r11d, %eax
    addl %r10d, %eax
    subl %r14d, %eax
    jns .LshiftGridpos
    addl 8(%rsp), %eax
.LshiftGridpos:
    xorl %edx, %edx
    divl %r13d  # eax=行, edx=列
    movq (%rbx,%rax,8), %rsi
    movl (%rsi,%rdx,4), %ecx
    movq (%r15,%rbp,8), %rsi
    movl %ecx, (%rsi,%r10,4)
    incl %r10d
    jmp .LshiftGridcol
.LshiftGridrown:
    incl %ebp
    jmp .LshiftGridrow
.LshiftGriddone:
    movq %r15, %rax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

