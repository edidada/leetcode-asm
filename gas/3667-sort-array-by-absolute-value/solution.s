# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3667. Sort Array By Absolute Value
    # int *sortByAbsoluteValue(int *nums, int numsSize, int *returnSize)
    # 复制到静态缓冲区后按绝对值做插入排序，绝对值相等时保持原相对顺序。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
av_buf:
    .zero 4096 * 4
    .text
    .globl sortByAbsoluteValue
sortByAbsoluteValue:
    pushq %rbx
    pushq %rbp
    leaq av_buf(%rip), %r8
    xorl %ecx, %ecx
.LsortByAbsoluteValuecopy:
    cmpl %esi, %ecx
    jge .LsortByAbsoluteValuesort_setup
    movl (%rdi,%rcx,4), %eax
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LsortByAbsoluteValuecopy
.LsortByAbsoluteValuesort_setup:
    movl %esi, (%rdx)
    movl $1, %ecx
.LsortByAbsoluteValueouter:
    cmpl %esi, %ecx
    jge .LsortByAbsoluteValuedone
    movl (%r8,%rcx,4), %ebx
    movl %ebx, %r9d
    sarl $31, %r9d
    movl %ebx, %ebp
    xorl %r9d, %ebp
    subl %r9d, %ebp
    movl %ecx, %r11d
    decl %r11d
.LsortByAbsoluteValueinner:
    cmpl $0, %r11d
    jl .LsortByAbsoluteValueplace
    movl (%r8,%r11,4), %eax
    movl %eax, %r10d
    sarl $31, %r10d
    xorl %r10d, %eax
    subl %r10d, %eax
    cmpl %ebp, %eax
    jle .LsortByAbsoluteValueplace
    movl (%r8,%r11,4), %eax
    movl %eax, 4(%r8,%r11,4)
    decl %r11d
    jmp .LsortByAbsoluteValueinner
.LsortByAbsoluteValueplace:
    incl %r11d
    movl %ebx, (%r8,%r11,4)
    incl %ecx
    jmp .LsortByAbsoluteValueouter
.LsortByAbsoluteValuedone:
    movq %r8, %rax
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

