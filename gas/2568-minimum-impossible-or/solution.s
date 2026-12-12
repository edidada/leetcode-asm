# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2568. Minimum Impossible OR
    # int minImpossibleOR(int* nums, int numsSize)
    #
    # 只需检查 2 的幂：某个 2^b 不在数组里，它就无法由其它元素按位或得到。
    .text
    .globl minImpossibleOR
minImpossibleOR:
    movq %rdi, %r8
    movl %esi, %r9d
    xorl %r10d, %r10d  # b
.LminImpossibleORbl:
    cmpl $31, %r10d
    jge .LminImpossibleORdone
    movl $1, %eax
    movl %r10d, %ecx
    shll %cl, %eax  # 2^b
    xorl %ecx, %ecx
.LminImpossibleORf:
    cmpl %r9d, %ecx
    jge .LminImpossibleORfound
    movslq %ecx, %rdx
    cmpl %eax, (%r8,%rdx,4)
    je .LminImpossibleORnext
    incl %ecx
    jmp .LminImpossibleORf
.LminImpossibleORfound:
    ret
.LminImpossibleORnext:
    incl %r10d
    jmp .LminImpossibleORbl
.LminImpossibleORdone:
    movl $1, %eax
    movl $30, %ecx
    shll %cl, %eax
    ret
    .section .note.GNU-stack,"",@progbits

