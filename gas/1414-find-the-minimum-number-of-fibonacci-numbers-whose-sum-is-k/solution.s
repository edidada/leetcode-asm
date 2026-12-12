# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1414. Find the Minimum Number of Fibonacci Numbers Whose Sum Is K
    # int findMinFibonacciNumbers(int k)
    #
    # 规模由小到大生成斐波那契数，再从大到小贪心扣除。
    .bss
    .balign 16
fb14:
    .zero 64 * 4
    .text
    .globl findMinFibonacciNumbers
findMinFibonacciNumbers:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # k
    leaq fb14(%rip), %r13
    movl $1, (%r13)
    movl $1, 4(%r13)
    movl $2, %r14d
.LfindMinFibonacciNumbersgen:
    movl %r14d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %ecx
    decl %eax
    movslq %eax, %rax
    addl (%r13,%rax,4), %ecx
    cmpl %r12d, %ecx
    jg .LfindMinFibonacciNumbersgend
    movslq %r14d, %rax
    movl %ecx, (%r13,%rax,4)
    incl %r14d
    jmp .LfindMinFibonacciNumbersgen
.LfindMinFibonacciNumbersgend:
    movl %r14d, %r15d
    decl %r15d  # 最大的不超过 k 的下标
    xorl %ebx, %ebx  # 计数
.LfindMinFibonacciNumbersl:
    cmpl $0, %r12d
    jle .LfindMinFibonacciNumbersfin
    testl %r15d, %r15d
    js .LfindMinFibonacciNumbersfin
    movslq %r15d, %rax
    movl (%r13,%rax,4), %ecx
    cmpl %r12d, %ecx
    jg .LfindMinFibonacciNumbersnx
    subl %ecx, %r12d
    incl %ebx
    jmp .LfindMinFibonacciNumbersl
.LfindMinFibonacciNumbersnx:
    decl %r15d
    jmp .LfindMinFibonacciNumbersl
.LfindMinFibonacciNumbersfin:
    movl %ebx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

