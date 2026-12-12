# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3895. Count Digit Appearances
    # int countDigitOccurrences(int *nums, int numsSize, int digit)
    # 对每个元素反复 (商, 余数) 拆分，余数等于 digit 就 +1；0 本身单独计一次。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = digit
    # 寄存器：r11d = digit，r15d = 答案，r8d = 商，r9d = 余数
    .text
    .globl countDigitOccurrences
countDigitOccurrences:
    pushq %r15
    movl %edx, %r11d  # 目标数字
    xorl %r15d, %r15d  # 答案
    xorl %ecx, %ecx
.LcountDigitOccurrencesouter:
    cmpl %esi, %ecx
    jge .LcountDigitOccurrencesdone
    movl (%rdi,%rcx,4), %r8d  # 商
    testl %r8d, %r8d
    jnz .LcountDigitOccurrencessplit
    testl %r11d, %r11d
    jnz .LcountDigitOccurrencesnext
    incl %r15d
    jmp .LcountDigitOccurrencesnext
.LcountDigitOccurrencessplit:
    movl $10, %r10d
.LcountDigitOccurrencesdloop:
    movl %r8d, %eax
    xorl %edx, %edx
    divl %r10d
    movl %eax, %r8d  # 新商
    movl %edx, %r9d  # 余数
    cmpl %r11d, %r9d
    jne .LcountDigitOccurrencesnocount
    incl %r15d
.LcountDigitOccurrencesnocount:
    testl %r8d, %r8d
    jnz .LcountDigitOccurrencesdloop
.LcountDigitOccurrencesnext:
    incl %ecx
    jmp .LcountDigitOccurrencesouter
.LcountDigitOccurrencesdone:
    movl %r15d, %eax
    popq %r15
    ret
    .section .note.GNU-stack,"",@progbits

