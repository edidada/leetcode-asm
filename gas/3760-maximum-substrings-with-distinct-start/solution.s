# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3760. Maximum Substrings With Distinct Start
    # int maxDistinct(char *s)
    # 每个子串的首字符必须互不相同，所以答案就是字符串中不同字符的个数。
    #
    # System V AMD64 ABI: rdi = s
    .bss
    .balign 4
seen_char:
    .zero 26 * 4
    .text
    .globl maxDistinct
maxDistinct:
    leaq seen_char(%rip), %r11
    xorl %eax, %eax
    xorl %r8d, %r8d
.LmaxDistinctclr:
    cmpl $26, %eax
    jge .LmaxDistinctscan
    movl $0, (%r11,%rax,4)
    incl %eax
    jmp .LmaxDistinctclr
.LmaxDistinctscan:
    movzbl (%rdi), %ecx
    testl %ecx, %ecx
    jz .LmaxDistinctdone
    subl $97, %ecx
    movslq %ecx, %rcx
    cmpl $0, (%r11,%rcx,4)
    jne .LmaxDistinctnext
    movl $1, (%r11,%rcx,4)
    incl %r8d
.LmaxDistinctnext:
    incq %rdi
    jmp .LmaxDistinctscan
.LmaxDistinctdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

