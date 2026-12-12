# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2745. Construct the Longest New String
    # int longestString(int x, int y, int z)
    #
    # AA 块与 BB 块必须交替，AB 块可插入任意位置。
    .text
    .globl longestString
longestString:
    movl %edx, %r8d  # z
    movl %edi, %eax  # x
    movl %esi, %ecx  # y
    cmpl %eax, %ecx
    jge .LlongestStringok
    movl %eax, %r9d
    movl %ecx, %eax
    movl %r9d, %ecx
.LlongestStringok:
    # eax = a, ecx = b
    movl %eax, %r9d
    addl %r9d, %r9d
    addl %r9d, %r9d  # 4a
    subl %eax, %ecx  # b - a
    cmpl $1, %ecx
    jle .LlongestStringe
    movl $1, %ecx
.LlongestStringe:
    addl %ecx, %ecx  # 2*min(b-a,1)
    addl %ecx, %r9d
    movl %r8d, %r10d
    addl %r10d, %r10d  # 2z
    addl %r10d, %r9d
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

