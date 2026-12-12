# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3285. Find Indices of Stable Mountains
    # int *stableMountains(int *height, int heightSize, int threshold, int *returnSize)
    # 山 i（i >= 1）是稳定的当且仅当 height[i-1] > threshold。
    # 结果写入静态数组。
    #
    # System V AMD64 ABI:
    #   rdi = height, esi = heightSize, edx = threshold, rcx = returnSize
    .bss
stable_buf:
    .zero 100 * 4
    .text
    .globl stableMountains
stableMountains:
    leaq stable_buf(%rip), %r8
    xorl %eax, %eax  # result count
    movl $0, (%rcx)
    movl $1, %r9d  # i = 1
.LstableMountainsloop:
    cmpl %esi, %r9d
    jge .LstableMountainsdone
    movl -4(%rdi,%r9,4), %r10d  # height[i - 1]
    cmpl %edx, %r10d
    jle .LstableMountainsnext
    movl %r9d, (%r8,%rax,4)
    incl %eax
.LstableMountainsnext:
    incl %r9d
    jmp .LstableMountainsloop
.LstableMountainsdone:
    movl %eax, (%rcx)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

