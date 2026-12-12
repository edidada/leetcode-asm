# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1131. Maximum of Absolute Value Expression
    # int maxAbsValExpr(int* arr1, int n1, int* arr2, int n2)
    #
    # |a[i]-a[j]| + |b[i]-b[j]| + |i-j| 去绝对值后有 4 种符号组合，
    # 每种组合下最大值就是 (该组合表达式的最大值 - 最小值)。
    .bss
    .balign 4
mave_mx:
    .zero 4 * 4
mave_mn:
    .zero 4 * 4
    .text
    .globl maxAbsValExpr
maxAbsValExpr:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    leaq mave_mx(%rip), %r14
    leaq mave_mn(%rip), %r15
    movl $-2147483648, (%r14)
    movl $-2147483648, 4(%r14)
    movl $-2147483648, 8(%r14)
    movl $-2147483648, 12(%r14)
    movl $2147483647, (%r15)
    movl $2147483647, 4(%r15)
    movl $2147483647, 8(%r15)
    movl $2147483647, 12(%r15)
    xorl %ebp, %ebp
.LmaxAbsValExprloop:
    cmpl %r12d, %ebp
    jge .LmaxAbsValExprdone
    movslq %ebp, %rax
    movl (%rbx,%rax,4), %ecx
    movl (%r13,%rax,4), %edx
    movl %ecx, %r8d
    addl %edx, %r8d
    addl %ebp, %r8d
    movl %ecx, %r9d
    subl %edx, %r9d
    addl %ebp, %r9d
    movl %edx, %r10d
    subl %ecx, %r10d
    addl %ebp, %r10d
    movl %ebp, %r11d
    subl %ecx, %r11d
    subl %edx, %r11d
    cmpl (%r14), %r8d
    jle .LmaxAbsValExprs1
    movl %r8d, (%r14)
.LmaxAbsValExprs1:
    cmpl (%r15), %r8d
    jge .LmaxAbsValExprs2
    movl %r8d, (%r15)
.LmaxAbsValExprs2:
    cmpl 4(%r14), %r9d
    jle .LmaxAbsValExprs3
    movl %r9d, 4(%r14)
.LmaxAbsValExprs3:
    cmpl 4(%r15), %r9d
    jge .LmaxAbsValExprs4
    movl %r9d, 4(%r15)
.LmaxAbsValExprs4:
    cmpl 8(%r14), %r10d
    jle .LmaxAbsValExprs5
    movl %r10d, 8(%r14)
.LmaxAbsValExprs5:
    cmpl 8(%r15), %r10d
    jge .LmaxAbsValExprs6
    movl %r10d, 8(%r15)
.LmaxAbsValExprs6:
    cmpl 12(%r14), %r11d
    jle .LmaxAbsValExprs7
    movl %r11d, 12(%r14)
.LmaxAbsValExprs7:
    cmpl 12(%r15), %r11d
    jge .LmaxAbsValExprnx
    movl %r11d, 12(%r15)
.LmaxAbsValExprnx:
    incl %ebp
    jmp .LmaxAbsValExprloop
.LmaxAbsValExprdone:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LmaxAbsValExprans:
    cmpl $4, %ecx
    jge .LmaxAbsValExprad
    movslq %ecx, %rdx
    movl (%r14,%rdx,4), %edx
    movslq %ecx, %r8
    subl (%r15,%r8,4), %edx
    cmpl %eax, %edx
    jle .LmaxAbsValExpran
    movl %edx, %eax
.LmaxAbsValExpran:
    incl %ecx
    jmp .LmaxAbsValExprans
.LmaxAbsValExprad:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

