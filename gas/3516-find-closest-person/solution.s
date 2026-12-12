# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3516. Find Closest Person
    # int findClosest(int x, int y, int z)
    # 比较 |x - z| 与 |y - z|：更近返回 1，更远返回 2，相同返回 0。
    #
    # System V AMD64 ABI: edi = x, esi = y, edx = z
    .text
    .globl findClosest
findClosest:
    movl %edi, %eax
    subl %edx, %eax
    movl %eax, %ecx
    sarl $31, %ecx
    xorl %ecx, %eax
    subl %ecx, %eax  # eax = |x - z|
    movl %esi, %r8d
    subl %edx, %r8d
    movl %r8d, %ecx
    sarl $31, %ecx
    xorl %ecx, %r8d
    subl %ecx, %r8d  # r8d = |y - z|
    cmpl %r8d, %eax
    jl .LfindClosestfirst
    jg .LfindClosestsecond
    xorl %eax, %eax
    ret
.LfindClosestfirst:
    movl $1, %eax
    ret
.LfindClosestsecond:
    movl $2, %eax
    ret
    .section .note.GNU-stack,"",@progbits

