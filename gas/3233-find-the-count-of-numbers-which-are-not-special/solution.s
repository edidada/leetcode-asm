# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3233. Find the Count of Numbers Which Are Not Special
    # int nonSpecialCount(int l, int r)
    # “特殊数”是某个质数的平方。统计 [l, r] 内的质数平方个数，
    # 再用区间长度减去它即可。
    #
    # System V AMD64 ABI: edi = l, esi = r
    .text
    .globl nonSpecialCount
nonSpecialCount:
    movl %esi, %r8d
    subl %edi, %r8d
    incl %r8d  # total = r - l + 1
    xorl %r9d, %r9d  # special count = 0
    movl $2, %ecx  # i = 2
.LnonSpecialCountouter:
    movl %ecx, %eax
    imull %eax, %eax  # sq = i * i
    cmpl %esi, %eax
    jg .LnonSpecialCountdone
    cmpl %edi, %eax
    jl .LnonSpecialCountnext  # sq < l，不在区间内
    # 判断 i 是否为质数
    movl %ecx, %r11d
    cmpl $2, %r11d
    jl .LnonSpecialCountnext
    movl $2, %r10d
.LnonSpecialCountprime:
    movl %r10d, %eax
    imull %eax, %eax
    cmpl %r11d, %eax
    jg .LnonSpecialCountis_prime
    movl %r11d, %eax
    xorl %edx, %edx
    divl %r10d
    testl %edx, %edx
    jz .LnonSpecialCountnext  # 合数
    incl %r10d
    jmp .LnonSpecialCountprime
.LnonSpecialCountis_prime:
    incl %r9d
.LnonSpecialCountnext:
    incl %ecx
    jmp .LnonSpecialCountouter
.LnonSpecialCountdone:
    movl %r8d, %eax
    subl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

