# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3232. Find if Digit Game Can Be Won
    # bool canAliceWin(int *nums, int numsSize)
    # Alice 选一位数、Bob 选两位数（或反过来）。双方总和不同则 Alice 必胜。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 al
    .text
    .globl canAliceWin
canAliceWin:
    xorl %eax, %eax  # sum of one-digit numbers
    xorl %edx, %edx  # sum of two-digit numbers
    xorl %ecx, %ecx
.LcanAliceWinloop:
    cmpl %esi, %ecx
    jge .LcanAliceWincompare
    movl (%rdi,%rcx,4), %r8d
    cmpl $10, %r8d
    jge .LcanAliceWintwo_digit
    addl %r8d, %eax
    jmp .LcanAliceWinnext
.LcanAliceWintwo_digit:
    addl %r8d, %edx
.LcanAliceWinnext:
    incl %ecx
    jmp .LcanAliceWinloop
.LcanAliceWincompare:
    subl %edx, %eax  # non-zero means the sums differ
    testl %eax, %eax
    setne %al
    movzbl %al, %eax
    ret
    .section .note.GNU-stack,"",@progbits

