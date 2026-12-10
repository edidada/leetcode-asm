# LeetCode 205. Isomorphic Strings
# bool isIsomorphic(char *s, char *t)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = t, 返回值 al
# 双向映射表：s 的字符只能固定映射到 t 的同一字符，反之亦然

    .text
    .globl  isIsomorphic
    .type   isIsomorphic, @function
isIsomorphic:
    pushq   %rbx
    pushq   %r12
    leaq    iso_map_s(%rip), %r8
    leaq    iso_map_t(%rip), %r9
    movq    %rdi, %rbx
    movq    %rsi, %r12
    xorl    %ecx, %ecx
.Liso_clr:
    movb    $0, (%r8,%rcx)
    movb    $0, (%r9,%rcx)
    incl    %ecx
    cmpl    $256, %ecx
    jl      .Liso_clr
    movq    %rbx, %rdi
    movq    %r12, %rsi
.Liso_loop:
    movzbl  (%rdi), %eax
    movzbl  (%rsi), %edx
    testb   %al, %al
    jz      .Liso_tail
    testb   %dl, %dl
    jz      .Liso_no
    movzbl  (%r8,%rax), %ecx
    testl   %ecx, %ecx
    jnz     .Liso_have_s
    movb    %dl, (%r8,%rax)
    jmp     .Liso_check_t
.Liso_have_s:
    cmpl    %edx, %ecx
    jne     .Liso_no
.Liso_check_t:
    movzbl  (%r9,%rdx), %ecx
    testl   %ecx, %ecx
    jnz     .Liso_have_t
    movb    %al, (%r9,%rdx)
    jmp     .Liso_next
.Liso_have_t:
    cmpl    %eax, %ecx
    jne     .Liso_no
.Liso_next:
    incq    %rdi
    incq    %rsi
    jmp     .Liso_loop
.Liso_tail:
    testb   %dl, %dl
    jnz     .Liso_no              # t 更长
    movl    $1, %eax
    popq    %r12
    popq    %rbx
    ret
.Liso_no:
    xorl    %eax, %eax
    popq    %r12
    popq    %rbx
    ret
    .size   isIsomorphic, .-isIsomorphic

    .bss
iso_map_s:
    .zero   256
iso_map_t:
    .zero   256

    .section .note.GNU-stack,"",@progbits