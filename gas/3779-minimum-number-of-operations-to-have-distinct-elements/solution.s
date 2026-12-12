# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3779. Minimum Number of Operations to Have Distinct Elements
    # int minOperations(int *nums, int numsSize)
    # 从右往左找「无重复后缀」的起点 s，每次操作删掉 3 个前缀元素，答案 = ceil(s / 3)。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 4
dup_mark:
    .zero 100002 * 4
dup_stamp:
    .zero 1 * 4
    .text
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    leaq dup_mark(%rip), %r11
    movl dup_stamp(%rip), %eax
    incl %eax
    movl %eax, dup_stamp(%rip)
    movl %eax, %r9d  # 本次标记
    xorl %r8d, %r8d  # 后缀起点 s
    movl %r12d, %ecx
    decl %ecx
.LminOperationsscan:
    testl %ecx, %ecx
    js .LminOperationsscan_done
    movslq (%rdi,%rcx,4), %rax
    cmpl %r9d, (%r11,%rax,4)
    je .LminOperationsdup
    movl %r9d, (%r11,%rax,4)
    decl %ecx
    jmp .LminOperationsscan
.LminOperationsdup:
    leal 1(%rcx), %r8d
.LminOperationsscan_done:
    leal 2(%r8), %eax
    xorl %edx, %edx
    movl $3, %ecx
    divl %ecx
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

