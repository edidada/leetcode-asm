# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 991. Broken Calculator
    # int brokenCalc(int startValue, int target)
    #
    # 逆向贪心：target 为偶数就除以 2，为奇数就加 1，直到不大于 startValue。
    .text
    .globl brokenCalc
brokenCalc:
    movl %edi, %eax
    movl %esi, %ecx
    xorl %r8d, %r8d
.LbrokenCalcloop:
    cmpl %eax, %ecx
    jle .LbrokenCalcdone
    testl $1, %ecx
    jz .LbrokenCalceven
    incl %ecx
    jmp .LbrokenCalccnt
.LbrokenCalceven:
    sarl $1, %ecx
.LbrokenCalccnt:
    incl %r8d
    jmp .LbrokenCalcloop
.LbrokenCalcdone:
    subl %ecx, %eax
    addl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

