# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1477. Find Two Non-overlapping Sub-arrays Each With Target Sum
    # int minSumOfLengths(int* arr, int arrSize, int target)
    #
    # 滑动窗口求每个右端点之前出现过的"和等于 target 的最短长度"，
    # 每遇到一个窗口就用 best[l-1] 拼出答案。
    .bss
best77:
    .zero 100005 * 4
    .text
    .globl minSumOfLengths
minSumOfLengths:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    leaq best77(%rip), %r14
    movl $1000000000, %r15d  # 答案
    xorl %r8d, %r8d  # l
    xorl %r9d, %r9d  # 窗口和
    xorl %ecx, %ecx  # r
.LminSumOfLengthsl:
    cmpl %r12d, %ecx
    jge .LminSumOfLengthsdn
    movslq %ecx, %rax
    addl (%rbx,%rax,4), %r9d
.LminSumOfLengthssw:
    cmpl %r13d, %r9d
    jle .LminSumOfLengthsswd
    movslq %r8d, %rax
    subl (%rbx,%rax,4), %r9d
    incl %r8d
    jmp .LminSumOfLengthssw
.LminSumOfLengthsswd:
    movl $1000000000, %esi
    testl %ecx, %ecx
    jz .LminSumOfLengthsnb
    movl %ecx, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %esi
.LminSumOfLengthsnb:
    cmpl %r13d, %r9d
    jne .LminSumOfLengthsstore
    movl %ecx, %edi
    subl %r8d, %edi
    incl %edi  # 窗口长度
    testl %r8d, %r8d
    jz .LminSumOfLengthsnocand
    movl %r8d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    cmpl $1000000000, %eax
    jge .LminSumOfLengthsnocand
    addl %edi, %eax
    cmpl %r15d, %eax
    jge .LminSumOfLengthsnocand
    movl %eax, %r15d
.LminSumOfLengthsnocand:
    cmpl %esi, %edi
    jge .LminSumOfLengthsstore
    movl %edi, %esi
.LminSumOfLengthsstore:
    movslq %ecx, %rax
    movl %esi, (%r14,%rax,4)
    incl %ecx
    jmp .LminSumOfLengthsl
.LminSumOfLengthsdn:
    movl %r15d, %eax
    cmpl $1000000000, %eax
    jl .LminSumOfLengthsret
    movl $-1, %eax
.LminSumOfLengthsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

