# LeetCode 784. Letter Case Permutation
# char **letterCasePermutation(char *s, int *returnSize)
#
# 枚举字母大小写的位掩码 0..2^r-1，每个掩码生成一份副本。
#
# System V AMD64 ABI: rdi = s, rsi = returnSize, 返回值 rax

    .text
    .globl  letterCasePermutation
    .type   letterCasePermutation, @function
letterCasePermutation:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movq    %rdi, %rbx
    movq    %rsi, %r12
    call    strlen@PLT
    movl    %eax, %r13d

    leaq    postab(%rip), %rdi
    xorl    %ecx, %ecx
    xorl    %r15d, %r15d
.Llc_scan:
    cmpl    %r13d, %ecx
    jge     .Llc_scan_done
    movslq  %ecx, %rax
    movzbl  (%rbx,%rax), %edx
    movl    %edx, %r8d
    orl     $0x20, %r8d
    cmpl    $97, %r8d               # 'a'
    jb      .Llc_scan_n
    cmpl    $122, %r8d              # 'z'
    ja      .Llc_scan_n
    movl    %ecx, (%rdi,%r15,4)
    incl    %r15d
.Llc_scan_n:
    incl    %ecx
    jmp     .Llc_scan

.Llc_scan_done:
    movl    %r15d, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    movl    %eax, %ebp
    movl    %eax, (%r12)

    movslq  %ebp, %rdi
    shlq    $3, %rdi
    call    malloc@PLT
    movq    %rax, %r14

    xorl    %r8d, %r8d              # mask
.Llc_mask_l:
    cmpl    %ebp, %r8d
    jge     .Llc_mask_done
    movq    %r8, (%rsp)
    leal    1(%r13), %edi
    movslq  %edi, %rdi
    call    malloc@PLT
    movq    (%rsp), %r8
    movslq  %r8d, %r9
    movq    %rax, (%r14,%r9,8)
    movq    %rax, %rdi
    movq    %rbx, %rsi
    leal    1(%r13), %edx
    movq    %r8, (%rsp)
    call    memcpy@PLT
    movq    (%rsp), %r8

    movslq  %r8d, %r10
    movq    (%r14,%r10,8), %r11
    leaq    postab(%rip), %rsi
    xorl    %ecx, %ecx
.Llc_bit_l:
    cmpl    %r15d, %ecx
    jge     .Llc_bit_done
    movl    %r8d, %edx
    movl    %ecx, %eax
    movl    %ecx, %r9d
    shrl    %cl, %edx
    testl   $1, %edx
    movslq  (%rsi,%r9,4), %rdx
    movzbl  (%r11,%rdx), %eax
    jz      .Llc_lower
    andl    $-33, %eax              # 去掉 0x20，转大写
    jmp     .Llc_store
.Llc_lower:
    orl     $0x20, %eax
.Llc_store:
    movb    %al, (%r11,%rdx)
    incl    %ecx
    jmp     .Llc_bit_l
.Llc_bit_done:
    incl    %r8d
    jmp     .Llc_mask_l

.Llc_mask_done:
    movl    %ebp, %eax
    movq    %r14, %rax

    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   letterCasePermutation, .-letterCasePermutation

    .bss
    .align  4
postab:
    .zero   128

    .section .note.GNU-stack,"",@progbits
