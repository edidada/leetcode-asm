# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1621. Number of Sets of K Non-Overlapping Line Segments
    # int numberOfSets(int n, int k)
    #
    # 答案 = C(n + k - 1, 2k) mod 1e9+7
    .bss
c21:
    .zero 2005 * 8
    .text
    .globl numberOfSets
numberOfSets:
    pushq %rbx
    leaq c21(%rip), %r8
    movl %edi, %ecx
    addl %esi, %ecx
    decl %ecx  # rows = n + k - 1
    movl %esi, %r9d
    addl %r9d, %r9d  # cols = 2k
    # 初始化
    xorl %eax, %eax
.LnumberOfSetsz:
    cmpl %r9d, %eax
    jg .LnumberOfSetszd
    movslq %eax, %rdx
    movq $0, (%r8,%rdx,8)
    incl %eax
    jmp .LnumberOfSetsz
.LnumberOfSetszd:
    movq $1, (%r8)
    movl $1, %r10d  # i
.LnumberOfSetsi:
    cmpl %ecx, %r10d
    jg .LnumberOfSetsid
    movl %r10d, %eax
    cmpl %r9d, %eax
    jle .LnumberOfSetscap
    movl %r9d, %eax
.LnumberOfSetscap:
    movl %eax, %ebx  # j 上限
.LnumberOfSetsj:
    testl %ebx, %ebx
    jz .LnumberOfSetsjd
    movslq %ebx, %rdx
    movq (%r8,%rdx,8), %rax
    movl %ebx, %r11d
    decl %r11d
    movslq %r11d, %r11
    addq (%r8,%r11,8), %rax
    movq $1000000007, %r11
    xorl %edx, %edx
    divq %r11
    movq %rdx, %rax  # 余数
    movslq %ebx, %rdx
    movq %rax, (%r8,%rdx,8)
    decl %ebx
    jmp .LnumberOfSetsj
.LnumberOfSetsjd:
    incl %r10d
    jmp .LnumberOfSetsi
.LnumberOfSetsid:
    movslq %r9d, %rdx
    movq (%r8,%rdx,8), %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

