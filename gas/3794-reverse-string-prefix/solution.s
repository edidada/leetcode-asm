# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3794. Reverse String Prefix
    # char *reversePrefix(char *s, int k)
    # 把前 k 个字符反转写回静态缓冲区，其余字符原样复制。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
rp_out:
    .zero 128 * 1
    .text
    .globl reversePrefix
reversePrefix:
    leaq rp_out(%rip), %r8
    xorl %ecx, %ecx
.LreversePrefixcopy_len:
    cmpb $0, (%rdi,%rcx,1)
    je .LreversePrefixcopy_len_done
    incl %ecx
    jmp .LreversePrefixcopy_len
.LreversePrefixcopy_len_done:
    movl %ecx, %r9d
    xorl %ecx, %ecx
.LreversePrefixprefix:
    cmpl %esi, %ecx
    jge .LreversePrefixsuffix
    movl %esi, %eax
    decl %eax
    subl %ecx, %eax
    movb (%rdi,%rax,1), %dl
    movb %dl, (%r8,%rcx,1)
    incl %ecx
    jmp .LreversePrefixprefix
.LreversePrefixsuffix:
    cmpl %r9d, %ecx
    jge .LreversePrefixdone
    movb (%rdi,%rcx,1), %dl
    movb %dl, (%r8,%rcx,1)
    incl %ecx
    jmp .LreversePrefixsuffix
.LreversePrefixdone:
    movb $0, (%r8,%r9,1)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

