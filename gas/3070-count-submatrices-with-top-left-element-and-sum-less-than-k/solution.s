# LeetCode 3070. Count Submatrices with Top-Left Element and Sum Less Than k
# int countSubmatrices(int **grid, int gridSize, int *gridColSize, int k)
# 二维前缀和放在静态缓冲区里，逐格累加并统计和小于 k 的位置个数。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, ecx = k

    .text
    .globl  countSubmatrices
    .type   countSubmatrices, @function
countSubmatrices:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movslq  %ecx, %r12
    movl    (%rdx), %r8d            # 列数
    leaq    pf9(%rip), %r9
    xorl    %ecx, %ecx
.Lcs_z:
    cmpl    $16900, %ecx
    jge     .Lcs_zd
    movq    $0, (%r9,%rcx,8)
    incl    %ecx
    jmp     .Lcs_z
.Lcs_zd:
    xorl    %r10d, %r10d            # 行
    xorl    %r13d, %r13d            # 答案
.Lcs_ol:
    cmpl    %esi, %r10d
    jge     .Lcs_old
    movslq  %r10d, %rax
    movq    (%rdi,%rax,8), %r11
    xorl    %ebx, %ebx              # 列
.Lcs_il:
    cmpl    %r8d, %ebx
    jge     .Lcs_ild
    movq    %r10, %rdx
    incq    %rdx
    imulq   $130, %rdx, %rdx
    leaq    1(%rdx,%rbx), %rdx
    movslq  (%r11,%rbx,4), %rcx
    movq    (%r9,%rdx,8), %rax
    addq    %rcx, %rax
    addq    -1040(%r9,%rdx,8), %rax
    addq    -8(%r9,%rdx,8), %rax
    subq    -1048(%r9,%rdx,8), %rax
    movq    %rax, (%r9,%rdx,8)
    cmpq    %r12, %rax
    jg      .Lcs_nx
    incl    %r13d
.Lcs_nx:
    incl    %ebx
    jmp     .Lcs_il
.Lcs_ild:
    incl    %r10d
    jmp     .Lcs_ol
.Lcs_old:
    movl    %r13d, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countSubmatrices, .-countSubmatrices

    .bss
    .align  8
pf9:
    .zero   135200

    .section .note.GNU-stack,"",@progbits