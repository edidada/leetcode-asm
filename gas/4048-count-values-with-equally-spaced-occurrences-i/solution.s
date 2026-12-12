# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4048. Count Values with Equally Spaced Occurrences I
    # int countSpecialIntegers(int *nums, int numsSize)
    # 统计"恰好出现 3 次且下标等差"的不同数值个数。
    #
    # System V AMD64 ABI: rdi = nums, esi = n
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
    xorl %ebx, %ebx  # i
.LcountSpecialIntegersouter:
    cmpl %r13d, %ebx
    jge .LcountSpecialIntegersdone
    # 只处理首次出现
    xorl %ecx, %ecx
.LcountSpecialIntegersfirstchk:
    cmpl %ebx, %ecx
    jge .LcountSpecialIntegersfirstok
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    movslq %ebx, %rax
    cmpl (%r12,%rax,4), %edx
    je .LcountSpecialIntegersinext
    incl %ecx
    jmp .LcountSpecialIntegersfirstchk
.LcountSpecialIntegersfirstok:
    # 收集出现位置
    movslq %ebx, %rax
    movl (%r12,%rax,4), %r15d  # 目标值
    xorl %r8d, %r8d  # 出现次数
    xorl %r9d, %r9d  # p1
    xorl %r10d, %r10d  # p2
    xorl %r11d, %r11d  # p3
    movl %ebx, %ecx
.LcountSpecialIntegerscollect:
    cmpl %r13d, %ecx
    jge .LcountSpecialIntegerscollected
    movslq %ecx, %rax
    cmpl %r15d, (%r12,%rax,4)
    jne .LcountSpecialIntegerscnext
    incl %r8d
    cmpl $1, %r8d
    jne .LcountSpecialIntegersc2
    movl %ecx, %r9d
    jmp .LcountSpecialIntegerscnext
.LcountSpecialIntegersc2:
    cmpl $2, %r8d
    jne .LcountSpecialIntegersc3
    movl %ecx, %r10d
    jmp .LcountSpecialIntegerscnext
.LcountSpecialIntegersc3:
    cmpl $3, %r8d
    jne .LcountSpecialIntegerscnext
    movl %ecx, %r11d
.LcountSpecialIntegerscnext:
    incl %ecx
    jmp .LcountSpecialIntegerscollect
.LcountSpecialIntegerscollected:
    cmpl $3, %r8d
    jne .LcountSpecialIntegersinext
    movl %r10d, %eax
    subl %r9d, %eax
    movl %r11d, %ecx
    subl %r10d, %ecx
    cmpl %ecx, %eax
    jne .LcountSpecialIntegersinext
    incl %r14d
.LcountSpecialIntegersinext:
    incl %ebx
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

