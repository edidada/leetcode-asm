# LeetCode 90. Subsets II
# int **subsetsWithDup(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  subsetsWithDup
    .type   subsetsWithDup, @function
subsetsWithDup:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r14              # nums
    movl    %esi, %r15d             # n
    movq    %rdx, %r12              # returnSize
    movq    %rcx, %r13              # returnColumnSizes

    leaq    s2_a(%rip), %rbx
    xorl    %ecx, %ecx
.Ls2_cp:
    cmpl    %r15d, %ecx
    jge     .Ls2_sort
    movslq  %ecx, %rax
    movl    (%r14,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Ls2_cp

.Ls2_sort:
    movl    $1, %ecx
.Ls2_so:
    cmpl    %r15d, %ecx
    jge     .Ls2_sorted
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %ecx, %r8d
.Ls2_si:
    testl   %r8d, %r8d
    jz      .Ls2_sins
    movslq  %r8d, %r9
    movl    -4(%rbx,%r9,4), %r10d
    cmpl    %edx, %r10d
    jle     .Ls2_sins
    movl    %r10d, (%rbx,%r9,4)
    decl    %r8d
    jmp     .Ls2_si
.Ls2_sins:
    movslq  %r8d, %r9
    movl    %edx, (%rbx,%r9,4)
    incl    %ecx
    jmp     .Ls2_so

.Ls2_sorted:
    movl    %r15d, s2_n(%rip)
    movl    $0, s2_cnt(%rip)
    xorl    %edi, %edi
    xorl    %esi, %esi
    call    .Ls2_rec

    movl    s2_cnt(%rip), %eax
    movl    %eax, (%r12)
    leaq    s2_cols(%rip), %rcx
    movq    %rcx, (%r13)
    leaq    s2_out(%rip), %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   subsetsWithDup, .-subsetsWithDup

# void Ls2_rec(int start, int depth)
.Ls2_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r14d             # start
    movl    %esi, %r15d             # depth

    movl    s2_cnt(%rip), %eax
    imull   $16, %eax, %eax
    movslq  %eax, %rax
    leaq    s2_buf(%rip), %rdx
    leaq    (%rdx,%rax,4), %rdx
    xorl    %ecx, %ecx
.Ls2_emit:
    cmpl    %r15d, %ecx
    jge     .Ls2_emitd
    leaq    s2_path(%rip), %rax
    movslq  %ecx, %rbx
    movl    (%rax,%rbx,4), %r8d
    movl    %r8d, (%rdx,%rbx,4)
    incl    %ecx
    jmp     .Ls2_emit
.Ls2_emitd:
    movl    s2_cnt(%rip), %eax
    leaq    s2_out(%rip), %rcx
    movslq  %eax, %rbx
    movq    %rdx, (%rcx,%rbx,8)
    leaq    s2_cols(%rip), %rcx
    movl    %r15d, (%rcx,%rbx,4)
    incl    %eax
    movl    %eax, s2_cnt(%rip)

    movl    %r14d, %r12d
    movl    s2_n(%rip), %r13d
.Ls2_loop:
    cmpl    %r13d, %r12d
    jge     .Ls2_ret
    cmpl    %r14d, %r12d
    jle     .Ls2_nodup
    leaq    s2_a(%rip), %rcx
    movslq  %r12d, %rdx
    movl    (%rcx,%rdx,4), %eax
    movslq  %r12d, %rdx
    cmpl    -4(%rcx,%rdx,4), %eax
    je      .Ls2_next
.Ls2_nodup:
    leaq    s2_a(%rip), %rcx
    movslq  %r12d, %rdx
    movl    (%rcx,%rdx,4), %eax
    leaq    s2_path(%rip), %rcx
    movslq  %r15d, %rdx
    movl    %eax, (%rcx,%rdx,4)
    leal    1(%r12d), %edi
    leal    1(%r15d), %esi
    call    .Ls2_rec
.Ls2_next:
    incl    %r12d
    jmp     .Ls2_loop
.Ls2_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  8
s2_a:
    .zero   64
s2_n:
    .zero   4
s2_cnt:
    .zero   4
s2_path:
    .zero   64
s2_buf:
    .zero   4096*16*4
s2_out:
    .zero   4096*8
s2_cols:
    .zero   4096*4

    .section .note.GNU-stack,"",@progbits
