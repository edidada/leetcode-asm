# LeetCode 899. Orderly Queue
# char *orderlyQueue(char *s, int k)
#
# k == 1 时只能整体轮转：取字典序最小的轮转；
# k >= 2 时等价于任意重排：直接升序排序。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

    .text
.Loq_cmp_char:
    movzbl  (%rdi), %eax
    movzbl  (%rsi), %edx
    subl    %edx, %eax
    ret

    .globl  orderlyQueue
    .type   orderlyQueue, @function
orderlyQueue:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d

    # 求长度
    xorl    %ecx, %ecx
.Loq_len:
    movzbl  (%rbx,%rcx), %eax
    testl   %eax, %eax
    jz      .Loq_lend
    incl    %ecx
    jmp     .Loq_len
.Loq_lend:
    movl    %ecx, %r13d

    cmpl    $1, %r12d
    jg      .Loq_sortall

    # k == 1：最小轮转
    xorl    %r14d, %r14d            # best start
    movl    $1, %ebp
.Loq_rot:
    cmpl    %r13d, %ebp
    jge     .Loq_rotend
    xorl    %ecx, %ecx
.Loq_cmp:
    cmpl    %r13d, %ecx
    jge     .Loq_rotn               # 完全相同，保留原 best
    movl    %ebp, %eax
    addl    %ecx, %eax
    cmpl    %r13d, %eax
    jl      .Loq_n1
    subl    %r13d, %eax
.Loq_n1:
    movslq  %eax, %rax
    movzbl  (%rbx,%rax), %edx
    movl    %r14d, %eax
    addl    %ecx, %eax
    cmpl    %r13d, %eax
    jl      .Loq_n2
    subl    %r13d, %eax
.Loq_n2:
    movslq  %eax, %rax
    movzbl  (%rbx,%rax), %eax
    cmpl    %eax, %edx
    jl      .Loq_better
    jg      .Loq_rotn
    incl    %ecx
    jmp     .Loq_cmp
.Loq_better:
    movl    %ebp, %r14d
.Loq_rotn:
    incl    %ebp
    jmp     .Loq_rot
.Loq_rotend:
    # 复制轮转到 buf
    leaq    buf(%rip), %rdi
    xorl    %ecx, %ecx
.Loq_cp:
    cmpl    %r13d, %ecx
    jge     .Loq_cpd
    movl    %r14d, %eax
    addl    %ecx, %eax
    cmpl    %r13d, %eax
    jl      .Loq_n3
    subl    %r13d, %eax
.Loq_n3:
    movslq  %eax, %rax
    movzbl  (%rbx,%rax), %edx
    movb    %dl, (%rdi,%rcx)
    incl    %ecx
    jmp     .Loq_cp
.Loq_cpd:
    movslq  %r13d, %rax
    movb    $0, (%rdi,%rax)
    leaq    buf(%rip), %rax
    jmp     .Loq_out

.Loq_sortall:
    movq    %rbx, %rdi
    movslq  %r13d, %rsi
    movl    $1, %edx
    leaq    .Loq_cmp_char(%rip), %rcx
    call    qsort@PLT
    movq    %rbx, %rax
.Loq_out:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   orderlyQueue, .-orderlyQueue

    .bss
buf:
    .zero   100000

    .section .note.GNU-stack,"",@progbits