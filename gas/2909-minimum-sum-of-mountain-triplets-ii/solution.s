# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2909. Minimum Sum of Mountain Triplets II
    # int minimumSum(int* nums, int numsSize)
    #
    .bss
    .balign 4
pre9b:
    .zero 100005 * 4
suf9b:
    .zero 100005 * 4
    .text
    .globl minimumSum
minimumSum:
    leaq pre9b(%rip), %r8
    leaq suf9b(%rip), %r9
    movl (%rdi), %eax
    xorl %ecx, %ecx
.LminimumSump:
    cmpl %esi, %ecx
    jge .LminimumSumpd
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %r10d
    cmpl %eax, %r10d
    jge .LminimumSumpn
    movl %r10d, %eax
.LminimumSumpn:
    movl %eax, (%r8,%rdx,4)
    incl %ecx
    jmp .LminimumSump
.LminimumSumpd:
    movl %esi, %ecx
    decl %ecx
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %eax
.LminimumSums:
    testl %ecx, %ecx
    js .LminimumSumsd
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %r10d
    cmpl %eax, %r10d
    jge .LminimumSumsn
    movl %r10d, %eax
.LminimumSumsn:
    movl %eax, (%r9,%rdx,4)
    decl %ecx
    jmp .LminimumSums
.LminimumSumsd:
    movl $2147483647, %eax
    movl $1, %ecx
.LminimumSuml:
    movl %esi, %edx
    decl %edx
    cmpl %edx, %ecx
    jge .LminimumSumld
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %r10d
    cmpl -4(%r8,%rdx,4), %r10d
    jle .LminimumSumnx
    cmpl 4(%r9,%rdx,4), %r10d
    jle .LminimumSumnx
    addl -4(%r8,%rdx,4), %r10d
    addl 4(%r9,%rdx,4), %r10d
    cmpl %eax, %r10d
    jge .LminimumSumnx
    movl %r10d, %eax
.LminimumSumnx:
    incl %ecx
    jmp .LminimumSuml
.LminimumSumld:
    cmpl $2147483647, %eax
    jne .LminimumSumr
    movl $-1, %eax
.LminimumSumr:
    ret
    .section .note.GNU-stack,"",@progbits

