# LeetCode 3212. Count Submatrices With Equal Frequency of X and Y
# int numberOfSubmatrices(char **grid, int gridSize, int *gridColSize)
# 所有候选子矩阵都必须包含 (0,0)，因此只需统计从 (0,0) 到 (i,j) 的前缀。
# 逐行滚动维护列方向前缀：xp[j] 为 rows 0..i、cols 0..j 中 X 的数量，
# yp[j] 同理。若 xp[j] > 0 且 xp[j] == yp[j]，就多一个合法子矩阵。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  numberOfSubmatrices
    .type   numberOfSubmatrices, @function
numberOfSubmatrices:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r8               # grid
    movl    %esi, %r9d              # 行数
    movq    %rdx, %r10              # gridColSize
    leaq    cs_xp(%rip), %r14
    leaq    cs_yp(%rip), %r15

    movq    %r14, %rdi
    movl    $1000, %ecx
    xorl    %eax, %eax
    cld
    rep stosl
    movq    %r15, %rdi
    movl    $1000, %ecx
    xorl    %eax, %eax
    rep stosl

    xorl    %esi, %esi              # 答案
    xorl    %r11d, %r11d            # 行
.Lns_rowloop:
    cmpl    %r9d, %r11d
    jge     .Lns_done
    movq    (%r8,%r11,8), %rbx
    movl    (%r10,%r11,4), %r12d    # 本行列数
    xorl    %r13d, %r13d            # 本行 X 前缀
    xorl    %ebp, %ebp              # 本行 Y 前缀
    xorl    %ecx, %ecx              # 列
.Lns_colloop:
    cmpl    %r12d, %ecx
    jge     .Lns_nextrow
    movzbl  (%rbx,%rcx), %eax
    cmpb    $88, %al                # 'X'
    jne     .Lns_not_x
    incl    %r13d
.Lns_not_x:
    cmpb    $89, %al                # 'Y'
    jne     .Lns_not_y
    incl    %ebp
.Lns_not_y:
    movl    (%r14,%rcx,4), %eax
    addl    %r13d, %eax
    movl    %eax, (%r14,%rcx,4)
    movl    (%r15,%rcx,4), %edx
    addl    %ebp, %edx
    movl    %edx, (%r15,%rcx,4)
    testl   %eax, %eax
    jle     .Lns_nextcol
    cmpl    %edx, %eax
    jne     .Lns_nextcol
    incl    %esi
.Lns_nextcol:
    incl    %ecx
    jmp     .Lns_colloop
.Lns_nextrow:
    incl    %r11d
    jmp     .Lns_rowloop
.Lns_done:
    movl    %esi, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numberOfSubmatrices, .-numberOfSubmatrices

    .bss
    .align  8
cs_xp:
    .zero   4000
cs_yp:
    .zero   4000

    .section .note.GNU-stack,"",@progbits