# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3591. Check if Any Element Has Prime Frequency
    # bool checkPrimeFrequency(int *nums, int numsSize)
    # 统计每个值的出现次数，只要存在一个出现次数为素数的元素就返回 true。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl checkPrimeFrequency
checkPrimeFrequency:
    subq $408, %rsp  # int counts[101], 含 1 字节对齐余量
    movq %rdi, %r8  # nums
    movq %rsp, %rdi
    xorl %eax, %eax
    movl $101, %ecx
    rep stosl
    xorl %ecx, %ecx
.LcheckPrimeFrequencycount:
    cmpl %esi, %ecx
    jge .LcheckPrimeFrequencycheck
    movl (%r8,%rcx,4), %eax
    incl (%rsp,%rax,4)
    incl %ecx
    jmp .LcheckPrimeFrequencycount
.LcheckPrimeFrequencycheck:
    xorl %ecx, %ecx
.LcheckPrimeFrequencycheck_loop:
    cmpl $101, %ecx
    jge .LcheckPrimeFrequencyfalse
    movl (%rsp,%rcx,4), %r10d
    cmpl $2, %r10d
    jl .LcheckPrimeFrequencynext
    movl $2, %r11d  # divisor
.LcheckPrimeFrequencytrial:
    movl %r11d, %eax
    imull %eax, %eax
    cmpl %r10d, %eax
    jg .LcheckPrimeFrequencyprime
    movl %r10d, %eax
    xorl %edx, %edx
    divl %r11d
    testl %edx, %edx
    jz .LcheckPrimeFrequencynext
    incl %r11d
    jmp .LcheckPrimeFrequencytrial
.LcheckPrimeFrequencyprime:
    movl $1, %eax
    addq $408, %rsp
    ret
.LcheckPrimeFrequencynext:
    incl %ecx
    jmp .LcheckPrimeFrequencycheck_loop
.LcheckPrimeFrequencyfalse:
    xorl %eax, %eax
    addq $408, %rsp
    ret
    .section .note.GNU-stack,"",@progbits

