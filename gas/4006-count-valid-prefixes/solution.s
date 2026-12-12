# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4006. Count Valid Prefixes
    # int countValidPrefixes(char *s)
    # 前缀能重排成 01 交替串，等价于 0 与 1 的个数差不超过 1。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl countValidPrefixes
countValidPrefixes:
    xorl %ecx, %ecx  # 0 的个数
    xorl %edx, %edx  # 1 的个数
    xorl %r8d, %r8d  # 有效前缀数
.LcountValidPrefixesloop:
    movzbl (%rdi), %eax
    testl %eax, %eax
    jz .LcountValidPrefixesdone
    cmpl $49, %eax
    je .LcountValidPrefixesone
    incl %ecx
    jmp .LcountValidPrefixescheck
.LcountValidPrefixesone:
    incl %edx
.LcountValidPrefixescheck:
    movl %ecx, %r9d
    subl %edx, %r9d
    movl %r9d, %r10d
    negl %r10d
    cmpl $0, %r9d
    jge .LcountValidPrefixesabsok
    movl %r10d, %r9d
.LcountValidPrefixesabsok:
    cmpl $1, %r9d
    jg .LcountValidPrefixesnext
    incl %r8d
.LcountValidPrefixesnext:
    incq %rdi
    jmp .LcountValidPrefixesloop
.LcountValidPrefixesdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

