# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3643. Flip Square Submatrix Vertically
    # int **flipSubmatrixVertically(int **grid, int gridSize, int *gridColSize, int x, int y, int k)
    # 在以 (x, y) 为左上角、边长 k 的子矩阵内，把第 t 行与第 k-1-t 行的对应区间元素互换。
    #
    # System V AMD64 ABI
    .text
    .globl flipSubmatrixVertically
flipSubmatrixVertically:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %r9d, %ebp
    shrl $1, %ebp
    xorl %r12d, %r12d
.LflipSubmatrixVerticallyrowloop:
    cmpl %ebp, %r12d
    jge .LflipSubmatrixVerticallydone
    movl %ecx, %eax
    addl %r12d, %eax
    movq (%rbx,%rax,8), %r13
    movl %ecx, %eax
    addl %r9d, %eax
    decl %eax
    subl %r12d, %eax
    movq (%rbx,%rax,8), %r14
    xorl %r11d, %r11d
.LflipSubmatrixVerticallycolloop:
    cmpl %r9d, %r11d
    jge .LflipSubmatrixVerticallynext_row
    movl %r8d, %eax
    addl %r11d, %eax
    movl (%r14,%rax,4), %edi
    movl (%r13,%rax,4), %edx
    movl %edi, (%r13,%rax,4)
    movl %edx, (%r14,%rax,4)
    incl %r11d
    jmp .LflipSubmatrixVerticallycolloop
.LflipSubmatrixVerticallynext_row:
    incl %r12d
    jmp .LflipSubmatrixVerticallyrowloop
.LflipSubmatrixVerticallydone:
    movq %rbx, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

