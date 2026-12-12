# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3909. Compare Sums of Bitonic Parts
    # int compareBitonicSums(int *nums, int numsSize)
    # 找到峰值（第一个开始下降的位置），分别累加上升段与下降段，峰值重复计入两边。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl compareBitonicSums
compareBitonicSums:
    xorl %ecx, %ecx
.LcompareBitonicSumspeak:
    leal 1(%rcx), %eax
    cmpl %esi, %eax
    jge .LcompareBitonicSumssum
    movl (%rdi,%rcx,4), %r8d
    movslq %eax, %rdx
    cmpl (%rdi,%rdx,4), %r8d
    jle .LcompareBitonicSumsnext
    jmp .LcompareBitonicSumssum
.LcompareBitonicSumsnext:
    incl %ecx
    jmp .LcompareBitonicSumspeak
.LcompareBitonicSumssum:
    xorl %r8d, %r8d  # 上升段和
    xorl %r9d, %r9d  # 下降段和
    xorl %edx, %edx
.LcompareBitonicSumsasc:
    cmpl %ecx, %edx
    jg .LcompareBitonicSumsdesc
    movslq %edx, %rax
    addl (%rdi,%rax,4), %r8d
    incl %edx
    jmp .LcompareBitonicSumsasc
.LcompareBitonicSumsdesc:
    movl %ecx, %edx
.LcompareBitonicSumsdloop:
    cmpl %esi, %edx
    jge .LcompareBitonicSumscmp
    movslq %edx, %rax
    addl (%rdi,%rax,4), %r9d
    incl %edx
    jmp .LcompareBitonicSumsdloop
.LcompareBitonicSumscmp:
    cmpl %r9d, %r8d
    jg .LcompareBitonicSumszero
    jl .LcompareBitonicSumsone
    movl $-1, %eax
    ret
.LcompareBitonicSumszero:
    xorl %eax, %eax
    ret
.LcompareBitonicSumsone:
    movl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

