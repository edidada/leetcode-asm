# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1636. Sort Array by Increasing Frequency
    # int* frequencySort(int* nums, int numsSize, int* returnSize)
    #
    # 值域 -100..100，先统计频次，再按 (频次升序, 数值降序) 输出。
    .bss
cnt36:
    .zero 205 * 4
out36:
    .zero 105 * 4
    .text
    .globl frequencySort
frequencySort:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %esi, (%rdx)  # returnSize = n
    leaq cnt36(%rip), %r13
    leaq out36(%rip), %r14
    xorl %ecx, %ecx
.LfrequencySortz:
    cmpl $201, %ecx
    jge .LfrequencySortzd
    movslq %ecx, %rax
    movl $0, (%r13,%rax,4)
    incl %ecx
    jmp .LfrequencySortz
.LfrequencySortzd:
    xorl %ecx, %ecx
.LfrequencySortc:
    cmpl %r12d, %ecx
    jge .LfrequencySortcd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    addl $100, %eax
    cdqe 
    incl (%r13,%rax,4)
    incl %ecx
    jmp .LfrequencySortc
.LfrequencySortcd:
    xorl %r15d, %r15d  # 输出位置
    movl $1, %r8d  # 目标频次
.LfrequencySortf:
    cmpl %r12d, %r8d
    jg .LfrequencySortfd
    movl $100, %r9d  # 数值从大到小
.LfrequencySortv:
    cmpl $-100, %r9d
    jl .LfrequencySortvd
    movl %r9d, %eax
    addl $100, %eax
    cdqe 
    cmpl %r8d, (%r13,%rax,4)
    jne .LfrequencySortvn
    movl %r8d, %r10d  # 输出 freq 份
.LfrequencySortrep:
    movslq %r15d, %rdx
    movl %r9d, (%r14,%rdx,4)
    incl %r15d
    decl %r10d
    jnz .LfrequencySortrep
.LfrequencySortvn:
    decl %r9d
    jmp .LfrequencySortv
.LfrequencySortvd:
    incl %r8d
    jmp .LfrequencySortf
.LfrequencySortfd:
    movq %r14, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

