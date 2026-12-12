# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 967. Numbers With Same Consecutive Differences
    # int* numsSameConsecDiff(int n, int k, int* returnSize)
    #
    # BFS 逐位扩展：每一位在末位数字 ±k 上生成新数字（k = 0 时只加一次）。
    .equ MAXC, 8192
    .bss
    .balign 4
cur:
    .zero 8192 * 4
nxt:
    .zero 8192 * 4
    .text
    .globl numsSameConsecDiff
numsSameConsecDiff:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d  # n
    movl %esi, %r13d  # k
    movq %rdx, %r14  # returnSize
    leaq cur(%rip), %rbx
    leaq nxt(%rip), %rbp
    xorl %r15d, %r15d  # 当前个数
    movl $1, %ecx
.LnumsSameConsecDiffseed:
    cmpl $10, %ecx
    jge .LnumsSameConsecDiffseedd
    movslq %r15d, %rax
    movl %ecx, (%rbx,%rax,4)
    incl %r15d
    incl %ecx
    jmp .LnumsSameConsecDiffseed
.LnumsSameConsecDiffseedd:
    movl $1, %r8d  # 当前位数
.LnumsSameConsecDifflevel:
    cmpl %r12d, %r8d
    jge .LnumsSameConsecDiffleveld
    xorl %r9d, %r9d  # 新个数
    xorl %ecx, %ecx  # 下标
.LnumsSameConsecDiffexpand:
    cmpl %r15d, %ecx
    jge .LnumsSameConsecDiffexpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r11d  # 当前数字 v
    movl %r11d, %eax
    xorl %edx, %edx
    movl $10, %r10d
    divl %r10d  # eax = 商, edx = 末位
    movl %edx, %r10d  # 末位
    # 先放较小的：末位 - k
    cmpl $0, %r13d
    je .LnumsSameConsecDiffplus
    movl %r10d, %edx
    subl %r13d, %edx
    js .LnumsSameConsecDiffplus
    movl %r11d, %eax
    imull $10, %eax, %eax
    addl %edx, %eax
    movslq %r9d, %rdx
    movl %eax, (%rbp,%rdx,4)
    incl %r9d
.LnumsSameConsecDiffplus:
    movl %r10d, %edx
    addl %r13d, %edx
    cmpl $9, %edx
    jg .LnumsSameConsecDiffexpn
    movl %r11d, %eax
    imull $10, %eax, %eax
    addl %edx, %eax
    movslq %r9d, %rdx
    movl %eax, (%rbp,%rdx,4)
    incl %r9d
.LnumsSameConsecDiffexpn:
    incl %ecx
    jmp .LnumsSameConsecDiffexpand
.LnumsSameConsecDiffexpd:
    # nxt -> cur
    xorl %ecx, %ecx
.LnumsSameConsecDiffmv:
    cmpl %r9d, %ecx
    jge .LnumsSameConsecDiffmvd
    movslq %ecx, %rax
    movl (%rbp,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LnumsSameConsecDiffmv
.LnumsSameConsecDiffmvd:
    movl %r9d, %r15d
    incl %r8d
    jmp .LnumsSameConsecDifflevel
.LnumsSameConsecDiffleveld:
    movl %r15d, (%r14)
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

