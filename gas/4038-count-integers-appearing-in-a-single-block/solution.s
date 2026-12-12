# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4038. Count Integers Appearing in a Single Block
    # int countSpecialIntegers(int *nums, int numsSize)
    # 对每个首次出现的值统计它形成多少个连续块，块数恰为 1 时计入答案。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl countSpecialIntegers
countSpecialIntegers:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    xorl %r14d, %r14d  # 答案
    xorl %ecx, %ecx  # i
.LcountSpecialIntegersouter:
    cmpl %r13d, %ecx
    jge .LcountSpecialIntegersdone
    # 只处理首次出现
    testl %ecx, %ecx
    jz .LcountSpecialIntegersfirst
    movl %ecx, %eax
    decl %eax
    cdqe 
    movl (%r12,%rax,4), %r15d
    movslq %ecx, %rax
    cmpl (%r12,%rax,4), %r15d
    je .LcountSpecialIntegersouternext
.LcountSpecialIntegersfirst:
    movslq %ecx, %rax
    movl (%r12,%rax,4), %r15d  # 值
    xorl %r8d, %r8d  # 块数
    xorl %edx, %edx  # j
.LcountSpecialIntegersinner:
    cmpl %r13d, %edx
    jge .LcountSpecialIntegerscheck
    movslq %edx, %rax
    cmpl %r15d, (%r12,%rax,4)
    jne .LcountSpecialIntegersinnernenext
    testl %edx, %edx
    jz .LcountSpecialIntegersnewblock
    movl %edx, %esi
    decl %esi
    movslq %esi, %rsi
    cmpl %r15d, (%r12,%rsi,4)
    je .LcountSpecialIntegersinnernenext
.LcountSpecialIntegersnewblock:
    incl %r8d
.LcountSpecialIntegersinnernenext:
    incl %edx
    jmp .LcountSpecialIntegersinner
.LcountSpecialIntegerscheck:
    cmpl $1, %r8d
    jne .LcountSpecialIntegersouternext
    incl %r14d
.LcountSpecialIntegersouternext:
    incl %ecx
    jmp .LcountSpecialIntegersouter
.LcountSpecialIntegersdone:
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

