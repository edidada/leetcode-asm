# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1499. Max Value of Equation
    # int findMaxValueOfEquation(int** points, int pointsSize, int* pointsColSize, int k)
    #
    # y_i + y_j + x_j - x_i = (y_j + x_j) + (y_i - x_i)，用单调队列维护窗口内最大的 (y - x)。
    .bss
dq99:
    .zero 100005 * 4
    .text
    .globl findMaxValueOfEquation
findMaxValueOfEquation:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %ecx, %r13d  # k
    leaq dq99(%rip), %r14
    movl $2147483648, %r15d  # 答案
    xorl %r8d, %r8d  # head
    xorl %r9d, %r9d  # tail
    xorl %ecx, %ecx  # j
.LfindMaxValueOfEquationl:
    cmpl %r12d, %ecx
    jge .LfindMaxValueOfEquationdn
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    movl (%rdx), %r10d  # x
    movl 4(%rdx), %r11d  # y
    # 过期
.LfindMaxValueOfEquationex:
    cmpl %r9d, %r8d
    jge .LfindMaxValueOfEquationexd
    movslq %r8d, %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rdx
    movl (%rdx), %edx
    movl %r10d, %esi
    subl %edx, %esi
    cmpl %r13d, %esi
    jle .LfindMaxValueOfEquationexd
    incl %r8d
    jmp .LfindMaxValueOfEquationex
.LfindMaxValueOfEquationexd:
    cmpl %r9d, %r8d
    jge .LfindMaxValueOfEquationpush
    movslq %r8d, %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rdx
    movl (%rdx), %edi  # x_f
    movl 4(%rdx), %esi  # y_f
    subl %edi, %esi  # y_f - x_f
    addl %r11d, %esi
    addl %r10d, %esi  # + y_j + x_j
    cmpl %r15d, %esi
    jle .LfindMaxValueOfEquationpush
    movl %esi, %r15d
.LfindMaxValueOfEquationpush:
    movl %r11d, %esi
    subl %r10d, %esi  # 当前 y - x
.LfindMaxValueOfEquationpb:
    cmpl %r9d, %r8d
    jge .LfindMaxValueOfEquationpbd
    movl %r9d, %edx
    decl %edx
    movslq %edx, %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rdx
    movl 4(%rdx), %edi
    subl (%rdx), %edi
    cmpl %esi, %edi
    jg .LfindMaxValueOfEquationpbd
    decl %r9d
    jmp .LfindMaxValueOfEquationpb
.LfindMaxValueOfEquationpbd:
    movslq %r9d, %rax
    movl %ecx, (%r14,%rax,4)
    incl %r9d
    incl %ecx
    jmp .LfindMaxValueOfEquationl
.LfindMaxValueOfEquationdn:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

