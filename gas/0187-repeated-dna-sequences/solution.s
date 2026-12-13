# LeetCode 187. Repeated DNA Sequences
# char **findRepeatedDnaSequences(char *s, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 10 个碱基编码为 20 位整数，1 MB 计数表记录状态。

    .bss
    .align 8
seen187: .zero 1048576
out187:  .zero 8192
buf187:  .zero 11264

    .text
    .globl  findRepeatedDnaSequences
    .type   findRepeatedDnaSequences, @function
findRepeatedDnaSequences:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movq    %rsi, %rbp
    movl    $0, (%rbp)
    leaq    seen187(%rip), %r13
    leaq    out187(%rip), %r14
    leaq    buf187(%rip), %r15

    xorl    %ecx, %ecx
.Lrd_len:
    cmpb    $0, (%r12,%rcx)
    je      .Lrd_len_done
    incl    %ecx
    jmp     .Lrd_len
.Lrd_len_done:
    movl    %ecx, %r10d
    cmpl    $10, %r10d
    jl      .Lrd_empty

    xorl    %r9d, %r9d
    xorl    %ebx, %ebx
.Lrd_win:
    movl    %r10d, %eax
    subl    $10, %eax
    cmpl    %eax, %ebx
    jg      .Lrd_fin
    xorl    %r8d, %r8d
    xorl    %ecx, %ecx
.Lrd_key:
    cmpl    $10, %ecx
    jge     .Lrd_key_done
    leal    (%rbx,%rcx), %eax
    movzbl  (%r12,%rax), %edx
    xorl    %eax, %eax
    cmpb    $67, %dl
    jne     .Lrd_k_g
    movl    $1, %eax
    jmp     .Lrd_k_acc
.Lrd_k_g:
    cmpb    $71, %dl
    jne     .Lrd_k_t
    movl    $2, %eax
    jmp     .Lrd_k_acc
.Lrd_k_t:
    cmpb    $84, %dl
    jne     .Lrd_k_acc
    movl    $3, %eax
.Lrd_k_acc:
    shll    $2, %r8d
    orl     %eax, %r8d
    incl    %ecx
    jmp     .Lrd_key
.Lrd_key_done:
    movzbl  (%r13,%r8), %eax
    cmpl    $0, %eax
    jne     .Lrd_maybe
    movb    $1, (%r13,%r8)
    jmp     .Lrd_wnext
.Lrd_maybe:
    cmpl    $1, %eax
    jne     .Lrd_wnext
    movb    $2, (%r13,%r8)
    movl    %r9d, %eax
    imull   $11, %eax, %eax
    leaq    (%r15,%rax), %rdi
    movq    %rdi, (%r14,%r9,8)
    incl    %r9d
    xorl    %ecx, %ecx
.Lrd_copy:
    cmpl    $10, %ecx
    jge     .Lrd_copy_done
    leal    (%rbx,%rcx), %eax
    movb    (%r12,%rax), %dl
    movb    %dl, (%rdi,%rcx)
    incl    %ecx
    jmp     .Lrd_copy
.Lrd_copy_done:
    movb    $0, 10(%rdi)
.Lrd_wnext:
    incl    %ebx
    jmp     .Lrd_win
.Lrd_fin:
    movl    %r9d, (%rbp)
    movq    %r14, %rax
    jmp     .Lrd_ret
.Lrd_empty:
    xorl    %eax, %eax
.Lrd_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findRepeatedDnaSequences, .-findRepeatedDnaSequences

    .section .note.GNU-stack,"",@progbits