# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2917. Find the K-or of an Array
    # int findKOr(int* nums, int numsSize, int k)
    #
    .text
    .globl findKOr
findKOr:
    xorl %r8d, %r8d
    xorl %ecx, %ecx
.LfindKOrbl:
    cmpl $31, %ecx
    jge .LfindKOrbld
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LfindKOril:
    cmpl %esi, %r10d
    jge .LfindKOrild
    movslq %r10d, %rax
    movl (%rdi,%rax,4), %eax
    btl %ecx, %eax
    jnc .LfindKOrin
    incl %r9d
.LfindKOrin:
    incl %r10d
    jmp .LfindKOril
.LfindKOrild:
    cmpl %edx, %r9d
    jl .LfindKOrbn
    movl $1, %eax
    shll %cl, %eax
    orl %eax, %r8d
.LfindKOrbn:
    incl %ecx
    jmp .LfindKOrbl
.LfindKOrbld:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

