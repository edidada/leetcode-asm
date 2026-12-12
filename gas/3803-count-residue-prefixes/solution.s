# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3803. Count Residue Prefixes
    # int residuePrefixes(char *s)
    # 边扫边统计前缀的不同字符数，若与 (长度 % 3) 相等就计数。
    #
    # System V AMD64 ABI: rdi = s
    .bss
    .balign 4
rp_seen:
    .zero 26 * 4
    .text
    .globl residuePrefixes
residuePrefixes:
    leaq rp_seen(%rip), %r11
    xorl %eax, %eax
.LresiduePrefixesclr:
    cmpl $26, %eax
    jge .LresiduePrefixesscan
    movl $0, (%r11,%rax,4)
    incl %eax
    jmp .LresiduePrefixesclr
.LresiduePrefixesscan:
    xorl %ecx, %ecx  # 前缀长度
    xorl %r8d, %r8d  # 不同字符数
    xorl %r9d, %r9d  # 答案
.LresiduePrefixesloop:
    movzbl (%rdi), %eax
    testl %eax, %eax
    jz .LresiduePrefixesfin
    incl %ecx
    subl $97, %eax
    movslq %eax, %rax
    cmpl $0, (%r11,%rax,4)
    jne .LresiduePrefixescount
    movl $1, (%r11,%rax,4)
    incl %r8d
.LresiduePrefixescount:
    movl %ecx, %eax
    movl $0, %edx
    movl $3, %esi
    divl %esi  # eax = len / 3, edx = len % 3
    cmpl %edx, %r8d
    jne .LresiduePrefixesnext
    incl %r9d
.LresiduePrefixesnext:
    incq %rdi
    jmp .LresiduePrefixesloop
.LresiduePrefixesfin:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

