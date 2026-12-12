# LeetCode 881. Boats to Save People
# int numRescueBoats(int *people, int peopleSize, int limit)
#
# 排序后双指针：最重的人尽量和最轻的人同船。
#
# System V AMD64 ABI: rdi = people, esi = peopleSize, edx = limit, 返回值 eax

    .text
.Lnb_cmp_int:
    movl    (%rdi), %eax
    movl    (%rsi), %edx
    subl    %edx, %eax
    ret

    .globl  numRescueBoats
    .type   numRescueBoats, @function
numRescueBoats:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %edx, %r13d

    movq    %rbx, %rdi
    movslq  %r12d, %rsi
    movl    $4, %edx
    leaq    .Lnb_cmp_int(%rip), %rcx
    call    qsort@PLT

    xorl    %r14d, %r14d            # 船数
    xorl    %ecx, %ecx              # lo
    movl    %r12d, %r8d
    decl    %r8d                    # hi
.Lnb_loop:
    cmpl    %r8d, %ecx
    jg      .Lnb_done
    incl    %r14d
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %r9d
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %r10d
    addl    %r10d, %r9d
    cmpl    %r13d, %r9d
    jg      .Lnb_hi_only
    incl    %ecx
.Lnb_hi_only:
    decl    %r8d
    jmp     .Lnb_loop
.Lnb_done:
    movl    %r14d, %eax
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numRescueBoats, .-numRescueBoats

    .section .note.GNU-stack,"",@progbits