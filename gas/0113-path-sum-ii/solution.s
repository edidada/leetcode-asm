# LeetCode 113. Path Sum II
# int **pathSum(struct TreeNode *root, int targetSum, int *returnSize, int **returnColumnSizes)
# GAS (AT&T syntax) / System V AMD64 ABI
# TreeNode: val 0, left 8, right 16

    .text
    .globl  pathSum
    .type   pathSum, @function
pathSum:
    pushq   %rbx
    pushq   %r12
    subq    $24, %rsp
    movq    %rcx, %r12              # returnColumnSizes
    movl    %esi, ps_tgt(%rip)
    movl    $0, ps_cnt(%rip)
    movl    $0, ps_dep(%rip)
    movq    %rdx, (%rsp)
    testq   %rdi, %rdi
    jz      .Lps_done
    xorl    %esi, %esi
    call    .Lps_rec
.Lps_done:
    movq    (%rsp), %rdx
    movl    ps_cnt(%rip), %eax
    movl    %eax, (%rdx)
    leaq    ps_cols(%rip), %rax
    movq    %rax, (%r12)
    leaq    ps_out(%rip), %rax
    addq    $24, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size   pathSum, .-pathSum

# void Lps_rec(struct TreeNode *node, int sum)
.Lps_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    addl    (%r12), %r13d
    movl    ps_dep(%rip), %r14d
    leaq    ps_path(%rip), %rax
    movslq  %r14d, %rcx
    movl    (%r12), %edx
    movl    %edx, (%rax,%rcx,4)
    incl    %r14d
    movl    %r14d, ps_dep(%rip)

    movq    8(%r12), %rax
    movq    16(%r12), %rdx
    testq   %rax, %rax
    jnz     .Lps_branch
    testq   %rdx, %rdx
    jnz     .Lps_branch
    cmpl    ps_tgt(%rip), %r13d
    jne     .Lps_pop

    movl    ps_cnt(%rip), %eax
    imull   $128, %eax, %eax
    movslq  %eax, %rax
    leaq    ps_buf(%rip), %rdi
    leaq    (%rdi,%rax,4), %rdi
    leaq    ps_path(%rip), %rsi
    movl    %r14d, %ecx
.Lps_copy:
    testl   %ecx, %ecx
    jz      .Lps_copied
    movl    (%rsi), %edx
    movl    %edx, (%rdi)
    addq    $4, %rsi
    addq    $4, %rdi
    decl    %ecx
    jmp     .Lps_copy
.Lps_copied:
    movl    ps_cnt(%rip), %eax
    imull   $128, %eax, %edx
    leaq    ps_buf(%rip), %rcx
    movslq  %edx, %rdx
    leaq    (%rcx,%rdx,4), %rcx
    leaq    ps_out(%rip), %rdx
    movslq  %eax, %rax
    movq    %rcx, (%rdx,%rax,8)
    leaq    ps_cols(%rip), %rdx
    movl    %r14d, (%rdx,%rax,4)
    incl    %eax
    movl    %eax, ps_cnt(%rip)
    jmp     .Lps_pop

.Lps_branch:
    testq   %rax, %rax
    jz      .Lps_right
    movq    %rax, %rdi
    movl    %r13d, %esi
    call    .Lps_rec
.Lps_right:
    movq    16(%r12), %rax
    testq   %rax, %rax
    jz      .Lps_pop
    movq    %rax, %rdi
    movl    %r13d, %esi
    call    .Lps_rec

.Lps_pop:
    decl    %r14d
    movl    %r14d, ps_dep(%rip)
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  8
ps_path:
    .zero   128*4
ps_buf:
    .zero   512*128*4
ps_cols:
    .zero   512*4
ps_out:
    .zero   512*8
ps_cnt:
    .zero   4
ps_dep:
    .zero   4
ps_tgt:
    .zero   4

    .section .note.GNU-stack,"",@progbits
