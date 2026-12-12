# LeetCode 6. Zigzag Conversion
# char *convert(char *s, int numRows)
#
# numRows == 1 或 numRows >= 串长时原样输出；否则按周期 cycle = 2*numRows-2
# 逐行取字符：每行先取 i，再取 i + cycle - 2*row（首末行没有第二个）。
#
# System V AMD64 ABI: rdi = s, esi = numRows

    .bss
cv_buf: .space 1024

    .text
    .globl convert
    .type convert, @function
convert:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movl    %esi, %r14d             # numRows
    leaq    cv_buf(%rip), %rbx

    xorl    %r13d, %r13d            # len
.Lcv_len:
    cmpb    $0, (%r12,%r13)
    je      .Lcv_len_done
    incl    %r13d
    jmp     .Lcv_len
.Lcv_len_done:
    cmpl    $1, %r14d
    jle     .Lcv_copy
    cmpl    %r13d, %r14d
    jge     .Lcv_copy

    movl    %r14d, %eax             # cycle = 2*numRows - 2
    addl    %eax, %eax
    subl    $2, %eax
    movl    %eax, %r15d

    xorl    %r10d, %r10d            # 输出下标
    xorl    %r8d, %r8d              # row
.Lcv_row:
    cmpl    %r14d, %r8d
    jge     .Lcv_zig_done
    movl    %r8d, %r9d              # i = row
.Lcv_iter:
    cmpl    %r13d, %r9d
    jge     .Lcv_row_next
    movslq  %r9d, %rcx
    movb    (%r12,%rcx), %al
    movslq  %r10d, %rdx
    movb    %al, (%rbx,%rdx)
    incl    %r10d

    testl   %r8d, %r8d
    jz      .Lcv_adv
    movl    %r14d, %eax
    decl    %eax
    cmpl    %eax, %r8d
    je      .Lcv_adv
    movl    %r15d, %eax             # k = i + cycle - 2*row
    subl    %r8d, %eax
    subl    %r8d, %eax
    addl    %r9d, %eax
    cmpl    %r13d, %eax
    jge     .Lcv_adv
    movslq  %eax, %rcx
    movb    (%r12,%rcx), %dl
    movslq  %r10d, %rcx
    movb    %dl, (%rbx,%rcx)
    incl    %r10d
.Lcv_adv:
    addl    %r15d, %r9d
    jmp     .Lcv_iter
.Lcv_row_next:
    incl    %r8d
    jmp     .Lcv_row
.Lcv_zig_done:
    movslq  %r10d, %rdx
    movb    $0, (%rbx,%rdx)
    jmp     .Lcv_ret

.Lcv_copy:
    xorl    %ecx, %ecx
.Lcv_cp:
    cmpl    %r13d, %ecx
    jge     .Lcv_cp_done
    movb    (%r12,%rcx), %al
    movb    %al, (%rbx,%rcx)
    incl    %ecx
    jmp     .Lcv_cp
.Lcv_cp_done:
    movb    $0, (%rbx,%rcx)
.Lcv_ret:
    movq    %rbx, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size convert, .-convert

    .section .note.GNU-stack,"",@progbits
