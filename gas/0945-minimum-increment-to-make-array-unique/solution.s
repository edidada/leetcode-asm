# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 945. Minimum Increment to Make Array Unique
    # int minIncrementForUnique(int* nums, int numsSize)
    #
    # 计数排序后在值域上贪心：每个值依次被抬到 max(值, 上一个已用值+1)。
    .equ MAXV, 100000
    .bss
    .balign 4
cnt:
    .zero 100000 * 4
    .text
    .globl minIncrementForUnique
minIncrementForUnique:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    movl $100001, %ecx
.LminIncrementForUniquez:
    movl %eax, (%rdi)
    addq $4, %rdi
    decl %ecx
    jnz .LminIncrementForUniquez
    leaq cnt(%rip), %rdi
    xorl %ecx, %ecx
.LminIncrementForUniquein:
    cmpl %r12d, %ecx
    jge .LminIncrementForUniqueind
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %edx, %rdx
    incl (%rdi,%rdx,4)
    incl %ecx
    jmp .LminIncrementForUniquein
.LminIncrementForUniqueind:
    xorq %r14, %r14  # 答案
    movl $-1, %r15d  # 上一个已用值
    xorl %r8d, %r8d  # 当前值 v
.LminIncrementForUniqueval:
    cmpl $100000, %r8d
    jg .LminIncrementForUniquevald
    movslq %r8d, %rax
    movl (%rdi,%rax,4), %r9d
    testl %r9d, %r9d
    jz .LminIncrementForUniquevnext
.LminIncrementForUniquecopies:
    testl %r9d, %r9d
    jz .LminIncrementForUniquevnext
    movl %r15d, %eax
    incl %eax
    cmpl %r8d, %eax
    jge .LminIncrementForUniqueuse
    movl %r8d, %eax
.LminIncrementForUniqueuse:
    movl %eax, %r15d  # 本次占用的值
    movl %eax, %edx
    subl %r8d, %edx  # 增量
    movslq %edx, %rdx
    addq %rdx, %r14
    decl %r9d
    jmp .LminIncrementForUniquecopies
.LminIncrementForUniquevnext:
    incl %r8d
    jmp .LminIncrementForUniqueval
.LminIncrementForUniquevald:
    movq %r14, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

