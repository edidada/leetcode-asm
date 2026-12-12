# LeetCode 77. Combinations
# int **combine(int n, int k, int *returnSize, int **returnColumnSizes)

    .bss
    .align 8
.Lco_n:
    .zero 4
.Lco_k:
    .zero 4
.Lco_cnt:
    .zero 4
.Lco_path:
    .zero 80
.Lco_buf:
    .zero 1600000
.Lco_out:
    .zero 160000
.Lco_cols:
    .zero 80000

    .text
# co_rec(edi = start, esi = depth)
.Lco_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    movl    %esi, %r13d
    cmpl    .Lco_k(%rip), %r13d
    jne     .Lcr_rec

    movl    .Lco_cnt(%rip), %eax
    imull   $20, %eax, %edx
    leaq    .Lco_buf(%rip), %rbx
    movslq  %edx, %rdx
    leaq    (%rbx,%rdx,4), %rbx
    leaq    .Lco_path(%rip), %rsi
    xorl    %ecx, %ecx
.Lcr_cp:
    cmpl    %r13d, %ecx
    jge     .Lcr_cp_done
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lcr_cp
.Lcr_cp_done:
    movl    .Lco_cnt(%rip), %eax
    leaq    .Lco_out(%rip), %rdx
    movslq  %eax, %rcx
    movq    %rbx, (%rdx,%rcx,8)
    leaq    .Lco_cols(%rip), %rdx
    movl    %r13d, (%rdx,%rcx,4)
    incl    %eax
    movl    %eax, .Lco_cnt(%rip)
    jmp     .Lcr_done

.Lcr_rec:
    movl    %r12d, %r14d
.Lcr_iloop:
    cmpl    .Lco_n(%rip), %r14d
    jg      .Lcr_done
    leaq    .Lco_path(%rip), %rbx
    movslq  %r13d, %rax
    movl    %r14d, (%rbx,%rax,4)
    movl    %r14d, %edi
    incl    %edi
    movl    %r13d, %esi
    incl    %esi
    call    .Lco_rec
    incl    %r14d
    jmp     .Lcr_iloop

.Lcr_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl combine
    .type combine, @function
combine:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movl    %edi, %r12d
    movl    %esi, %r13d
    movq    %rdx, %r14
    movq    %rcx, (%rsp)
    movl    %r12d, .Lco_n(%rip)
    movl    %r13d, .Lco_k(%rip)
    movl    $0, .Lco_cnt(%rip)

    testl   %r13d, %r13d
    jz      .Lcm_fin
    movl    $1, %edi
    xorl    %esi, %esi
    call    .Lco_rec
.Lcm_fin:
    movl    .Lco_cnt(%rip), %eax
    movl    %eax, (%r14)
    movq    (%rsp), %rcx
    leaq    .Lco_cols(%rip), %rax
    movq    %rax, (%rcx)
    leaq    .Lco_out(%rip), %rax

    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size combine, .-combine

    .section .note.GNU-stack,"",@progbits
