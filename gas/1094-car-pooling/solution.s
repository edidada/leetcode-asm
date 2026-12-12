# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1094. Car Pooling
    # int carPooling(int** trips, int tripsSize, int* tripsColSize, int capacity)
    #
    # 位置只有 0..1000，用差分数组：每个行程在 from 处 +num，在 to 处 -num；
    # 最后前缀和扫一遍，任何位置人数超过 capacity 就返回 0。
    .bss
    .balign 4
cp_diff:
    .zero 1005 * 4
    .text
    .globl carPooling
    .globl carPooling
carPooling:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %ecx, %r13d
    leaq cp_diff(%rip), %rdi
    xorl %eax, %eax
    movl $1002, %ecx
    rep stosl
    leaq cp_diff(%rip), %r14
    xorl %ecx, %ecx
.LcarPoolingb:
    cmpl %r12d, %ecx
    jge .LcarPoolingbd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    movl (%rdx), %eax
    movl 4(%rdx), %r8d
    movl 8(%rdx), %r9d
    movslq %r8d, %r8
    addl %eax, (%r14,%r8,4)
    movslq %r9d, %r9
    subl %eax, (%r14,%r9,4)
    incl %ecx
    jmp .LcarPoolingb
.LcarPoolingbd:
    xorl %ebp, %ebp
    xorl %ecx, %ecx
.LcarPoolings:
    cmpl $1001, %ecx
    jge .LcarPoolingok
    movslq %ecx, %rax
    addl (%r14,%rax,4), %ebp
    cmpl %r13d, %ebp
    jg .LcarPoolingno
    incl %ecx
    jmp .LcarPoolings
.LcarPoolingok:
    movl $1, %eax
    jmp .LcarPoolingret
.LcarPoolingno:
    xorl %eax, %eax
.LcarPoolingret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

