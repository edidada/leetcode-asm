# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3289. The Two Sneaky Numbers of Digitville
    # int *getSneakyNumbers(int *nums, int numsSize, int *returnSize)
    # 统计每个数字出现的次数，出现两次的两个数字就是答案。
    # 结果写入静态数组。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
sneaky_counts:
    .zero 100 * 4
sneaky_result:
    .zero 2 * 4
    .text
    .globl getSneakyNumbers
getSneakyNumbers:
    leaq sneaky_counts(%rip), %r8
    leaq sneaky_result(%rip), %r9
    xorl %ecx, %ecx
.LgetSneakyNumberszero:
    cmpl %esi, %ecx
    jge .LgetSneakyNumberscount_init
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LgetSneakyNumberszero
.LgetSneakyNumberscount_init:
    xorl %ecx, %ecx
.LgetSneakyNumberscount:
    cmpl %esi, %ecx
    jge .LgetSneakyNumberscollect_init
    movl (%rdi,%rcx,4), %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LgetSneakyNumberscount
.LgetSneakyNumberscollect_init:
    xorl %eax, %eax  # result count
    xorl %ecx, %ecx
.LgetSneakyNumberscollect:
    cmpl %esi, %ecx
    jge .LgetSneakyNumbersdone
    cmpl $2, (%r8,%rcx,4)
    jne .LgetSneakyNumbersnext
    movl %ecx, (%r9,%rax,4)
    incl %eax
.LgetSneakyNumbersnext:
    incl %ecx
    jmp .LgetSneakyNumberscollect
.LgetSneakyNumbersdone:
    movl %eax, (%rdx)
    movq %r9, %rax
    ret
    .section .note.GNU-stack,"",@progbits

