# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3442. Maximum Difference Between Even and Odd Frequency I
    # int maxDifference(char *s)
    # 统计每个字母的频次，答案为「最大奇频次 - 最小偶频次」。
    #
    # System V AMD64 ABI: rdi = s, 返回值 eax
    .bss
    .balign 4
letter_counts:
    .zero 26 * 4
    .text
    .globl maxDifference
maxDifference:
    leaq letter_counts(%rip), %r8
    xorl %ecx, %ecx
.LmaxDifferencezero:
    movl $0, (%r8,%rcx,4)
    incl %ecx
    cmpl $26, %ecx
    jl .LmaxDifferencezero
    xorl %ecx, %ecx
.LmaxDifferencecount:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    je .LmaxDifferencescan
    subl $97, %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LmaxDifferencecount
.LmaxDifferencescan:
    movl $-1, %r9d  # 最大奇频次
    movl $2147483647, %r10d  # 最小偶频次
    xorl %ecx, %ecx
.LmaxDifferencescan_loop:
    cmpl $26, %ecx
    jge .LmaxDifferencedone
    movl (%r8,%rcx,4), %eax
    testl %eax, %eax
    je .LmaxDifferencenext
    testl $1, %eax
    jz .LmaxDifferenceeven
    cmpl %r9d, %eax
    cmovgl %eax, %r9d
    jmp .LmaxDifferencenext
.LmaxDifferenceeven:
    cmpl %r10d, %eax
    cmovll %eax, %r10d
.LmaxDifferencenext:
    incl %ecx
    jmp .LmaxDifferencescan_loop
.LmaxDifferencedone:
    movl %r9d, %eax
    subl %r10d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

