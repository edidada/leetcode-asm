# LeetCode 765. Couples Holding Hands
# int minSwapsCouples(int *row, int rowSize)
#
# 把每个座位对 (2i, 2i+1) 上两人的情侣编号合并到同一个集合，
# 最后答案是 情侣数 - 连通分量数。
#
# System V AMD64 ABI: rdi = row, esi = rowSize, 返回值 eax

    .text
    .globl  minSwapsCouples
    .type   minSwapsCouples, @function
minSwapsCouples:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %rbx              # row
    movl    %esi, %r12d
    shrl    $1, %r12d               # 情侣数

    leaq    g_par(%rip), %rdi
    xorl    %ecx, %ecx
.Lmc_init:
    cmpl    %r12d, %ecx
    jge     .Lmc_unions
    movl    %ecx, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lmc_init

.Lmc_unions:
    xorl    %r13d, %r13d
.Lmc_uloop:
    cmpl    %r12d, %r13d
    jge     .Lmc_count
    movl    %r13d, %eax
    shll    $1, %eax
    movslq  %eax, %rax
    movl    (%rbx,%rax,4), %edi
    shrl    $1, %edi
    call    .Lmc_uf_find
    movl    %eax, %ebp
    movl    %r13d, %eax
    shll    $1, %eax
    incl    %eax
    movslq  %eax, %rax
    movl    (%rbx,%rax,4), %edi
    shrl    $1, %edi
    call    .Lmc_uf_find
    cmpl    %ebp, %eax
    je      .Lmc_unext
    leaq    g_par(%rip), %rdx
    movslq  %eax, %rcx
    movl    %ebp, (%rdx,%rcx,4)
.Lmc_unext:
    incl    %r13d
    jmp     .Lmc_uloop

.Lmc_count:
    xorl    %r14d, %r14d
    xorl    %r13d, %r13d
.Lmc_cloop:
    cmpl    %r12d, %r13d
    jge     .Lmc_done
    movl    %r13d, %edi
    call    .Lmc_uf_find
    cmpl    %r13d, %eax
    jne     .Lmc_cnext
    incl    %r14d
.Lmc_cnext:
    incl    %r13d
    jmp     .Lmc_cloop
.Lmc_done:
    movl    %r12d, %eax
    subl    %r14d, %eax

    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minSwapsCouples, .-minSwapsCouples

# uf_find(edi) -> eax
.Lmc_uf_find:
    leaq    g_par(%rip), %rdx
    movl    %edi, %eax
.Lmc_fl:
    movslq  %eax, %rcx
    movl    (%rdx,%rcx,4), %esi
    cmpl    %eax, %esi
    je      .Lmc_fdone
    movl    %esi, %eax
    jmp     .Lmc_fl
.Lmc_fdone:
    ret

    .bss
    .align  4
g_par:
    .zero   24000

    .section .note.GNU-stack,"",@progbits
