# LeetCode 57. Insert Interval
# int **insert(int **intervals, int n, int *colSize, int *newInterval, int newLen,
#              int *returnSize, int **returnColumnSizes)

    .bss
    .align 8
.Lii_ns:
    .zero 4
.Lii_ne:
    .zero 4
.Lii_buf:
    .zero 80000
.Lii_out:
    .zero 80000
.Lii_cols:
    .zero 40000

    .text
# ii_emit(ecx = start, edx = end)；r15d = 当前条数
.Lii_emit:
    movl    %r15d, %eax
    shll    $1, %eax
    movslq  %eax, %rax
    leaq    .Lii_buf(%rip), %rsi
    leaq    (%rsi,%rax,4), %rsi
    movl    %ecx, (%rsi)
    movl    %edx, 4(%rsi)
    leaq    .Lii_out(%rip), %rax
    movslq  %r15d, %rdi
    movq    %rsi, (%rax,%rdi,8)
    leaq    .Lii_cols(%rip), %rax
    movl    $2, (%rax,%rdi,4)
    incl    %r15d
    ret

    .globl insert
    .type insert, @function
insert:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rcx, %r14
    movq    %r9, %r10
    movq    56(%rsp), %r11

    movl    (%r14), %eax
    movl    %eax, .Lii_ns(%rip)
    movl    4(%r14), %eax
    movl    %eax, .Lii_ne(%rip)
    xorl    %r15d, %r15d
    xorl    %r8d, %r8d

.Lii_loop1:
    cmpl    %r13d, %r8d
    jge     .Lii_merge
    movslq  %r8d, %rax
    movq    (%r12,%rax,8), %rsi
    movl    4(%rsi), %edx
    cmpl    .Lii_ns(%rip), %edx
    jge     .Lii_merge
    movl    (%rsi), %ecx
    call    .Lii_emit
    incl    %r8d
    jmp     .Lii_loop1

.Lii_merge:
    cmpl    %r13d, %r8d
    jge     .Lii_new
    movslq  %r8d, %rax
    movq    (%r12,%rax,8), %rsi
    movl    (%rsi), %ecx
    cmpl    .Lii_ne(%rip), %ecx
    jg      .Lii_new
    cmpl    .Lii_ns(%rip), %ecx
    jge     .Lii_m1
    movl    %ecx, .Lii_ns(%rip)
.Lii_m1:
    movl    4(%rsi), %edx
    cmpl    .Lii_ne(%rip), %edx
    jle     .Lii_m2
    movl    %edx, .Lii_ne(%rip)
.Lii_m2:
    incl    %r8d
    jmp     .Lii_merge

.Lii_new:
    movl    .Lii_ns(%rip), %ecx
    movl    .Lii_ne(%rip), %edx
    call    .Lii_emit

.Lii_rest:
    cmpl    %r13d, %r8d
    jge     .Lii_fin
    movslq  %r8d, %rax
    movq    (%r12,%rax,8), %rsi
    movl    (%rsi), %ecx
    movl    4(%rsi), %edx
    call    .Lii_emit
    incl    %r8d
    jmp     .Lii_rest

.Lii_fin:
    movl    %r15d, (%r10)
    leaq    .Lii_cols(%rip), %rax
    movq    %rax, (%r11)
    leaq    .Lii_out(%rip), %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size insert, .-insert

    .section .note.GNU-stack,"",@progbits
