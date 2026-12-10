# LeetCode 386. Lexicographical Numbers
# int *lexicalOrder(int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, rsi = returnSize
# 前缀树先序遍历：1..9 为根，逐个接上 0..9 的子节点

    .text
    .globl  lexicalOrder
    .type   lexicalOrder, @function
lexicalOrder:
    pushq   %rbx
    pushq   %r12
    pushq   %r14
    movq    %rsi, %r12              # returnSize
    movl    %edi, %ebx              # n
    movl    $0, (%r12)
    movl    $1, %r14d               # 首位 1..9
.Llo_top:
    cmpl    %ebx, %r14d
    jg      .Llo_fin
    movl    %r14d, %edi
    movl    %ebx, %esi
    movq    %r12, %rdx
    call    .Llex_dfs
    incl    %r14d
    cmpl    $9, %r14d
    jle     .Llo_top
.Llo_fin:
    leaq    lo_res(%rip), %rax
    popq    %r14
    popq    %r12
    popq    %rbx
    ret
    .size   lexicalOrder, .-lexicalOrder

# k 前缀遍历：%edi = k，%esi = n，%rdx = 计数指针
.Llex_dfs:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movl    %edi, %ebx              # k
    movl    %esi, %ebp              # n
    movq    %rdx, %r12              # cnt
    movl    (%r12), %eax
    leaq    lo_res(%rip), %r10
    movl    %ebx, (%r10,%rax,4)     # 输出 k
    incl    %eax
    movl    %eax, (%r12)
    xorl    %r13d, %r13d            # 末尾追加的数字
.Lld_child:
    movl    %ebx, %edi
    imull   $10, %edi
    addl    %r13d, %edi
    cmpl    %ebp, %edi
    jg      .Lld_done
    movl    %ebp, %esi
    movq    %r12, %rdx
    call    .Llex_dfs
    incl    %r13d
    cmpl    $9, %r13d
    jle     .Lld_child
.Lld_done:
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
lo_res:
    .zero   20020

    .section .note.GNU-stack,"",@progbits