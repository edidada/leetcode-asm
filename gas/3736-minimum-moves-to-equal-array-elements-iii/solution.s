# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3736. Minimum Moves to Equal Array Elements III
    # int minMoves(int* nums, int numsSize)
    #
    .text
    .globl minMoves
minMoves:
    movl (%rdi), %ecx
    xorl %edx, %edx
.LminMovesmx:
    cmpl %esi, %edx
    jge .LminMovesmxd
    movslq %edx, %rax
    movl (%rdi,%rax,4), %eax
    cmpl %ecx, %eax
    jle .LminMovesn
    movl %eax, %ecx
.LminMovesn:
    incl %edx
    jmp .LminMovesmx
.LminMovesmxd:
    xorl %r8d, %r8d
    xorl %edx, %edx
.LminMovessm:
    cmpl %esi, %edx
    jge .LminMovessmd
    movslq %edx, %rax
    movl (%rdi,%rax,4), %eax
    movl %ecx, %r9d
    subl %eax, %r9d
    addl %r9d, %r8d
    incl %edx
    jmp .LminMovessm
.LminMovessmd:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

