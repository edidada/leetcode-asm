# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4120. Count Dominant Elements
    # int countDominantElements(int *nums, int numsSize)
    # 元素要 >= 相邻元素平均值，等价于 2*nums[i] >= 邻居和（只有一个邻居时直接比较）。
    #
    # System V AMD64 ABI: rdi = nums, esi = n
    .text
    .globl countDominantElements
countDominantElements:
    movl $1, %r8d
    cmpl $1, %esi
    jle .LcountDominantElementssingledone
    xorl %r9d, %r9d  # 答案
    xorl %ecx, %ecx  # i
.LcountDominantElementsloop:
    cmpl %esi, %ecx
    jge .LcountDominantElementsdone
    movl (%rdi,%rcx,4), %eax
    testl %ecx, %ecx
    jz .LcountDominantElementsleft
    leal 1(%ecx), %edx
    cmpl %esi, %edx
    jge .LcountDominantElementsright
    # 两个邻居：2*a >= left + right
    movl -4(%rdi,%rcx,4), %edx
    addl 4(%rdi,%rcx,4), %edx
    imull $2, %eax, %r8d
    cmpl %edx, %r8d
    jge .LcountDominantElementsinc
    jmp .LcountDominantElementsnext
.LcountDominantElementsleft:
    # 只有右邻居
    cmpl 4(%rdi), %eax
    jge .LcountDominantElementsinc
    jmp .LcountDominantElementsnext
.LcountDominantElementsright:
    # 只有左邻居
    cmpl -4(%rdi,%rcx,4), %eax
    jge .LcountDominantElementsinc
    jmp .LcountDominantElementsnext
.LcountDominantElementsinc:
    incl %r9d
.LcountDominantElementsnext:
    incl %ecx
    jmp .LcountDominantElementsloop
.LcountDominantElementsdone:
    movl %r9d, %eax
    ret
.LcountDominantElementssingledone:
    movl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

