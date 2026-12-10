# LeetCode 2075. Decode the Slanted Ciphertext
# char *decodeCiphertext(char *encodedText, int rows)
# 把 encodedText 按行填入 rows x cols 矩阵，然后从第一行每个起点沿右下方向
# 读对角线，最后去掉末尾空格。
#
# System V AMD64 ABI: rdi = encodedText, esi = rows

    .text
    .globl  decodeCiphertext
    .type   decodeCiphertext, @function
decodeCiphertext:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # encodedText
    movl    %esi, %r12d             # rows
    xorl    %r13d, %r13d
.Ldc_len_loop:
    cmpb    $0, (%rbx,%r13)
    je      .Ldc_len_done
    incl    %r13d
    jmp     .Ldc_len_loop
.Ldc_len_done:

    movl    %r13d, %eax
    xorl    %edx, %edx
    divl    %r12d
    movl    %eax, %r14d             # cols

    leaq    decoded_cipher_buffer(%rip), %r15
    xorl    %r8d, %r8d              # output length
    xorl    %ecx, %ecx              # start column
.Ldc_col_loop:
    cmpl    %r14d, %ecx
    jge     .Ldc_trim
    xorl    %esi, %esi              # row
    movl    %ecx, %edx              # column
.Ldc_cell_loop:
    cmpl    %r12d, %esi
    jge     .Ldc_next_col
    cmpl    %r14d, %edx
    jge     .Ldc_next_col
    movl    %esi, %eax
    imull   %r14d, %eax
    addl    %edx, %eax
    movb    (%rbx,%rax), %r9b
    movb    %r9b, (%r15,%r8)
    incl    %r8d
    incl    %esi
    incl    %edx
    jmp     .Ldc_cell_loop
.Ldc_next_col:
    incl    %ecx
    jmp     .Ldc_col_loop

.Ldc_trim:
    testl   %r8d, %r8d
    jz      .Ldc_terminate
    leal    -1(%r8), %eax
    cmpb    $32, (%r15,%rax)
    jne     .Ldc_terminate
    movl    %eax, %r8d
    jmp     .Ldc_trim
.Ldc_terminate:
    movb    $0, (%r15,%r8)
    movq    %r15, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   decodeCiphertext, .-decodeCiphertext

    .bss
decoded_cipher_buffer:
    .zero   200005

    .section .note.GNU-stack,"",@progbits