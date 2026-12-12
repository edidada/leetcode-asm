# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3982. Sum of Integers with Maximum Digit Range
    # int maxDigitRange(int *nums, int numsSize)
    # 逐个数求「最大数字 - 最小数字」，记录最大值，再把等于最大值的数累加。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    # digit_range(edi) -> eax
digit_range:
    movl %edi, %eax
    xorl %r8d, %r8d  # 最大值初值
    movl $9, %r9d  # 最小值初值
    movl $10, %r10d
.Ldigit_rangeloop:
    xorl %edx, %edx
    divl %r10d
    cmpl %r8d, %edx
    jle .Ldigit_rangenomax
    movl %edx, %r8d
.Ldigit_rangenomax:
    cmpl %r9d, %edx
    jge .Ldigit_rangenomin
    movl %edx, %r9d
.Ldigit_rangenomin:
    testl %eax, %eax
    jnz .Ldigit_rangeloop
    movl %r8d, %eax
    subl %r9d, %eax
    ret
    .globl maxDigitRange
maxDigitRange:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl $-1, %r14d  # 最大 digit range
    xorl %ebx, %ebx
    xorl %r15d, %r15d
.LmaxDigitRangefirst:
    cmpl %r13d, %r15d
    jge .LmaxDigitRangesum
    movslq %r15d, %rax
    movl (%r12,%rax,4), %edi
    call digit_range
    cmpl %r14d, %eax
    jle .LmaxDigitRangen1
    movl %eax, %r14d
.LmaxDigitRangen1:
    incl %r15d
    jmp .LmaxDigitRangefirst
.LmaxDigitRangesum:
    xorl %eax, %eax  # 总和
    xorl %r15d, %r15d
.LmaxDigitRangeeach:
    cmpl %r13d, %r15d
    jge .LmaxDigitRangedone
    movslq %r15d, %rdx
    movl (%r12,%rdx,4), %r8d
    movl %r8d, %edi
    pushq %r8
    call digit_range
    popq %r8
    cmpl %r14d, %eax
    jne .LmaxDigitRangenext
    addl %r8d, %ebx
.LmaxDigitRangenext:
    incl %r15d
    jmp .LmaxDigitRangeeach
.LmaxDigitRangedone:
    movl %ebx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

