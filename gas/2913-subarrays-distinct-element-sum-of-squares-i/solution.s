# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2913. Subarrays Distinct Element Sum of Squares I
    # int sumCounts(int* nums, int numsSize)
    #
    .bss
    .balign 4
seen9c:
    .zero 128 * 4
    .text
    .globl sumCounts
sumCounts:
    xorl %eax, %eax
    xorl %r8d, %r8d
.LsumCountsol:
    cmpl %esi, %r8d
    jge .LsumCountsold
    leaq seen9c(%rip), %r9
    xorl %ecx, %ecx
.LsumCountsz:
    cmpl $101, %ecx
    jge .LsumCountszd
    movl $0, (%r9,%rcx,4)
    incl %ecx
    jmp .LsumCountsz
.LsumCountszd:
    xorl %r10d, %r10d
    movl %r8d, %r11d
.LsumCountsil:
    cmpl %esi, %r11d
    jge .LsumCountsild
    movslq %r11d, %rdx
    movl (%rdi,%rdx,4), %ecx
    movslq %ecx, %rcx
    cmpl $0, (%r9,%rcx,4)
    jne .LsumCountsskip
    movl $1, (%r9,%rcx,4)
    incl %r10d
.LsumCountsskip:
    movl %r10d, %edx
    imull %r10d, %edx
    addl %edx, %eax
    incl %r11d
    jmp .LsumCountsil
.LsumCountsild:
    incl %r8d
    jmp .LsumCountsol
.LsumCountsold:
    ret
    .section .note.GNU-stack,"",@progbits

