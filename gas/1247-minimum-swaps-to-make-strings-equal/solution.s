# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1247. Minimum Swaps to Make Strings Equal
    # int minimumSwap(char* s1, char* s2)
    #
    # 统计错位类型：xy = (s1[i]='x', s2[i]='y')，yx 反之。
    # 两个同型错位一次交换可以修好一对；两个异型错位需要两次交换。
    # 所以 xy、yx 必须同奇偶，否则无解。
    .text
    .globl minimumSwap
minimumSwap:
    xorl %r8d, %r8d  # xy
    xorl %r9d, %r9d  # yx
    xorl %ecx, %ecx
.LminimumSwapl:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    je .LminimumSwapd
    movzbl (%rsi,%rcx,1), %edx
    cmpb %dl, %al
    je .LminimumSwapn
    cmpb $120, %al  # 'x'
    jne .LminimumSwapyx
    incl %r8d
    jmp .LminimumSwapn
.LminimumSwapyx:
    incl %r9d
.LminimumSwapn:
    incl %ecx
    jmp .LminimumSwapl
.LminimumSwapd:
    movl %r8d, %eax
    andl $1, %eax
    movl %r9d, %ecx
    andl $1, %ecx
    cmpl %ecx, %eax
    jne .LminimumSwapbad
    # ans = xy/2 + yx/2 + 2*(xy&1)
    movl %r8d, %eax
    shrl $1, %eax
    movl %r9d, %ecx
    shrl $1, %ecx
    addl %ecx, %eax
    movl %r8d, %ecx
    andl $1, %ecx
    addl %ecx, %ecx
    addl %ecx, %eax
    ret
.LminimumSwapbad:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

