# LeetCode 682. Baseball Game
# int calPoints(char **operations, int operationsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = operations, esi = operationsSize, 返回值 eax
# 数组模拟栈并同步维护总分

    .text
    .globl  calPoints
    .type   calPoints, @function
calPoints:
    pushq   %rbx
    pushq   %r12
    leaq    baseball_stack(%rip), %r8
    xorl    %eax, %eax              # 总分
    xorl    %r9d, %r9d              # 栈深
    xorl    %ecx, %ecx              # 操作下标
.Lbp_loop:
    cmpl    %esi, %ecx
    jge     .Lbp_done
    movq    (%rdi,%rcx,8), %rdx
    movb    (%rdx), %r10b
    cmpb    $43, %r10b              # '+'
    je      .Lbp_plus
    cmpb    $68, %r10b              # 'D'
    je      .Lbp_double
    cmpb    $67, %r10b              # 'C'
    je      .Lbp_cancel
    xorl    %r12d, %r12d            # 解析值
    movl    $1, %ebx                # 符号
    cmpb    $45, (%rdx)             # '-'
    jne     .Lbp_digits
    movl    $-1, %ebx
    incq    %rdx
.Lbp_digits:
    movzbl  (%rdx), %r10d
    testb   %r10b, %r10b
    jz      .Lbp_parsed
    subl    $48, %r10d
    imull   $10, %r12d, %r12d
    addl    %r10d, %r12d
    incq    %rdx
    jmp     .Lbp_digits
.Lbp_parsed:
    imull   %ebx, %r12d
    movl    %r12d, (%r8,%r9,4)
    addl    %r12d, %eax
    incl    %r9d
    jmp     .Lbp_next
.Lbp_plus:
    movl    -8(%r8,%r9,4), %r10d
    addl    -4(%r8,%r9,4), %r10d
    movl    %r10d, (%r8,%r9,4)
    addl    %r10d, %eax
    incl    %r9d
    jmp     .Lbp_next
.Lbp_double:
    movl    -4(%r8,%r9,4), %r10d
    addl    %r10d, %r10d
    movl    %r10d, (%r8,%r9,4)
    addl    %r10d, %eax
    incl    %r9d
    jmp     .Lbp_next
.Lbp_cancel:
    decl    %r9d
    subl    (%r8,%r9,4), %eax
.Lbp_next:
    incl    %ecx
    jmp     .Lbp_loop
.Lbp_done:
    popq    %r12
    popq    %rbx
    ret
    .size   calPoints, .-calPoints

    .bss
    .align  4
baseball_stack:
    .zero   4000

    .section .note.GNU-stack,"",@progbits