# LeetCode 67. Add Binary
# char *addBinary(char *a, char *b)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = a, rsi = b, 返回值 rax
# 低位对齐逐位相加，从缓冲区尾部倒着写结果

    .text
    .globl  addBinary
    .type   addBinary, @function
addBinary:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13
    xorl    %r14d, %r14d
.Lab_la:
    cmpb    $0, (%r12,%r14)
    je      .Lab_la_done
    incl    %r14d
    jmp     .Lab_la
.Lab_la_done:
    xorl    %r15d, %r15d
.Lab_lb:
    cmpb    $0, (%r13,%r15)
    je      .Lab_lb_done
    incl    %r15d
    jmp     .Lab_lb
.Lab_lb_done:
    decl    %r14d                   # 指向末位
    decl    %r15d
    leaq    ab_buf(%rip), %r9
    addq    $20000, %r9             # 末尾（含终止符位置）
    xorl    %r10d, %r10d            # 进位
.Lab_loop:
    movl    %r10d, %eax
    cmpl    $0, %r14d
    jl      .Lab_no_a
    movzbl  (%r12,%r14), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
.Lab_no_a:
    cmpl    $0, %r15d
    jl      .Lab_no_b
    movzbl  (%r13,%r15), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
.Lab_no_b:
    testl   %eax, %eax
    jnz     .Lab_emit
    cmpl    $0, %r14d
    jge     .Lab_emit
    cmpl    $0, %r15d
    jge     .Lab_emit
    jmp     .Lab_done
.Lab_emit:
    xorl    %edx, %edx
    movl    $2, %ecx
    divl    %ecx                    # eax = 和 / 2，edx = 和 % 2
    movl    %eax, %r10d             # 新进位
    addb    $48, %dl
    decq    %r9
    movb    %dl, (%r9)
    decl    %r14d
    decl    %r15d
    jmp     .Lab_loop
.Lab_done:
    movq    %r9, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   addBinary, .-addBinary

    .bss
ab_buf:
    .zero   20001

    .section .note.GNU-stack,"",@progbits