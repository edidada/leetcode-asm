# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 970. Powerful Integers
    # int* powerfulIntegers(int x, int y, int bound, int* returnSize)
    #
    # 枚举 x^i 与 y^j（均不超过 bound）的所有组合，和不超过 bound 就收集去重。
    .equ MAXC, 4096
    .bss
    .balign 4
res:
    .zero 4096 * 4
rcnt:
    .zero 1 * 4
    .text
    .globl powerfulIntegers
powerfulIntegers:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d  # x
    movl %esi, %r13d  # y
    movl %edx, %r14d  # bound
    movq %rcx, %r15  # returnSize
    leaq res(%rip), %rbx
    movl $0, rcnt(%rip)
    movl $1, %r8d  # xi
.LpowerfulIntegersxi:
    cmpl %r14d, %r8d
    jg .LpowerfulIntegersxid
    movl $1, %r9d  # yj
.LpowerfulIntegersyj:
    cmpl %r14d, %r9d
    jg .LpowerfulIntegersyjd
    movl %r8d, %eax
    addl %r9d, %eax
    cmpl %r14d, %eax
    jg .LpowerfulIntegersynext
    # 去重插入
    leaq rcnt(%rip), %rsi
    movl (%rsi), %ecx
    xorl %edx, %edx
.LpowerfulIntegersdup:
    cmpl %ecx, %edx
    jge .LpowerfulIntegersadd
    movslq %edx, %rdi
    cmpl %eax, (%rbx,%rdi,4)
    je .LpowerfulIntegersynext
    incl %edx
    jmp .LpowerfulIntegersdup
.LpowerfulIntegersadd:
    movslq %ecx, %rdi
    movl %eax, (%rbx,%rdi,4)
    incl %ecx
    movl %ecx, (%rsi)
.LpowerfulIntegersynext:
    # yj *= y（y == 1 时跳出）
    cmpl $1, %r13d
    je .LpowerfulIntegersyjd
    movl %r9d, %eax
    imull %r13d, %eax
    movl %eax, %r9d
    jmp .LpowerfulIntegersyj
.LpowerfulIntegersyjd:
    cmpl $1, %r12d
    je .LpowerfulIntegersxid
    movl %r8d, %eax
    imull %r12d, %eax
    movl %eax, %r8d
    jmp .LpowerfulIntegersxi
.LpowerfulIntegersxid:
    leaq rcnt(%rip), %rsi
    movl (%rsi), %eax
    movl %eax, (%r15)
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

