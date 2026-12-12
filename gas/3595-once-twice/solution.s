# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3595. Once Twice
    # int *onceTwice(int *nums, int numsSize, int *returnSize)
    # 统计每个值的出现次数，返回 [恰好出现一次的元素个数, 恰好出现两次的元素个数]。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 4
once_twice_counts:
    .zero 1001 * 4
once_twice_result:
    .zero 2 * 4
    .text
    .globl onceTwice
onceTwice:
    leaq once_twice_counts(%rip), %r8
    movq %rdi, %r9  # nums
    movq %r8, %rdi
    xorl %eax, %eax
    movl $1001, %ecx
    rep stosl
    xorl %ecx, %ecx
.LonceTwicecount:
    cmpl %esi, %ecx
    jge .LonceTwicetally
    movl (%r9,%rcx,4), %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LonceTwicecount
.LonceTwicetally:
    xorl %ecx, %ecx
    xorl %r10d, %r10d  # once = 0
    xorl %r11d, %r11d  # twice = 0
.LonceTwicetally_loop:
    cmpl $1001, %ecx
    jge .LonceTwicedone
    movl (%r8,%rcx,4), %eax
    cmpl $1, %eax
    jne .LonceTwicenot_once
    incl %r10d
    jmp .LonceTwicenext
.LonceTwicenot_once:
    cmpl $2, %eax
    jne .LonceTwicenext
    incl %r11d
.LonceTwicenext:
    incl %ecx
    jmp .LonceTwicetally_loop
.LonceTwicedone:
    leaq once_twice_result(%rip), %r8
    movl %r10d, (%r8)
    movl %r11d, 4(%r8)
    movl $2, (%rdx)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

