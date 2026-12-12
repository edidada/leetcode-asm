# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3663. Find the Least Frequent Digit
    # int getLeastFrequentDigit(int n)
    # 统计 0-9 的出现次数，在出现过的数字中找频率最小且数值最小的那个。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl getLeastFrequentDigit
getLeastFrequentDigit:
    subq $40, %rsp  # int counts[10]
    movl %edi, %r9d  # n
    movq %rsp, %rdi
    xorl %eax, %eax
    movl $10, %ecx
    rep stosl
    movl %r9d, %eax
.LgetLeastFrequentDigitdigits:
    testl %eax, %eax
    jz .LgetLeastFrequentDigitfind_min
    xorl %edx, %edx
    movl $10, %ecx
    divl %ecx
    incl (%rsp,%rdx,4)
    jmp .LgetLeastFrequentDigitdigits
.LgetLeastFrequentDigitfind_min:
    movl $2147483647, %r8d  # minimum frequency
    xorl %ecx, %ecx
.LgetLeastFrequentDigitmin_loop:
    cmpl $10, %ecx
    jge .LgetLeastFrequentDigitfind_digit
    movl (%rsp,%rcx,4), %eax
    testl %eax, %eax
    jz .LgetLeastFrequentDigitmin_next
    cmpl %r8d, %eax
    jge .LgetLeastFrequentDigitmin_next
    movl %eax, %r8d
.LgetLeastFrequentDigitmin_next:
    incl %ecx
    jmp .LgetLeastFrequentDigitmin_loop
.LgetLeastFrequentDigitfind_digit:
    xorl %ecx, %ecx
.LgetLeastFrequentDigitdigit_loop:
    cmpl $10, %ecx
    jge .LgetLeastFrequentDigitfallback
    movl (%rsp,%rcx,4), %eax
    cmpl %r8d, %eax
    je .LgetLeastFrequentDigitfound
    incl %ecx
    jmp .LgetLeastFrequentDigitdigit_loop
.LgetLeastFrequentDigitfound:
    movl %ecx, %eax
    addq $40, %rsp
    ret
.LgetLeastFrequentDigitfallback:
    xorl %eax, %eax
    addq $40, %rsp
    ret
    .section .note.GNU-stack,"",@progbits

