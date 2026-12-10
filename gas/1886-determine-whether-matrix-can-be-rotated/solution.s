# LeetCode 1886. Determine Whether Matrix Can Be Rotated
# bool findRotation(int **mat, int matSize, int *matColSize,
#                   int **target, int targetSize, int *targetColSize)
# 依次检查 mat 顺时针旋转 0、90、180、270 度后是否等于 target。
# 旋转后的 result[i][j] 与原矩阵对应关系：
#   90 度:  mat[n-1-j][i]
#   180 度: mat[n-1-i][n-1-j]
#   270 度: mat[j][n-1-i]
#
# System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize,
#                     rcx = target, r8d = targetSize, r9 = targetColSize

    .text
    .globl  findRotation
    .type   findRotation, @function
findRotation:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # mat
    movq    %rcx, %r13              # target
    movl    (%rdx), %r15d           # n = matColSize[0]
    xorl    %ebx, %ebx              # 旋转次数

.Lfr_try:
    cmpl    $4, %ebx
    jge     .Lfr_false
    movq    %r12, %rdi
    movq    %r13, %rsi
    movl    %r15d, %edx
    movl    %ebx, %ecx
    call    .Lcheck_rotation
    testl   %eax, %eax
    jnz     .Lfr_true
    incl    %ebx
    jmp     .Lfr_try

.Lfr_true:
    movl    $1, %eax
    jmp     .Lfr_ret
.Lfr_false:
    xorl    %eax, %eax
.Lfr_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findRotation, .-findRotation

# 检查 mat 旋转 k 次后是否等于 target
# rdi = mat, rsi = target, edx = n, ecx = k，返回 eax = 0/1
.Lcheck_rotation:
    pushq   %rbx
    movl    %ecx, %ebx              # 保存旋转次数
    xorl    %r8d, %r8d              # i
.Lcr_row:
    cmpl    %edx, %r8d
    jge     .Lcr_yes
    movq    (%rsi,%r8,8), %r10      # target 第 i 行
    xorl    %r9d, %r9d              # j
.Lcr_col:
    cmpl    %edx, %r9d
    jge     .Lcr_next_row
    testl   %ebx, %ebx
    jz      .Lcr_rot0
    cmpl    $1, %ebx
    je      .Lcr_rot1
    cmpl    $2, %ebx
    je      .Lcr_rot2
    # 270 度: (si, sj) = (j, n-1-i)
    movl    %r9d, %eax
    leal    -1(%rdx), %ecx
    subl    %r8d, %ecx
    jmp     .Lcr_compare
.Lcr_rot0:
    movl    %r8d, %eax
    movl    %r9d, %ecx
    jmp     .Lcr_compare
.Lcr_rot1:
    leal    -1(%rdx), %eax
    subl    %r9d, %eax
    movl    %r8d, %ecx
    jmp     .Lcr_compare
.Lcr_rot2:
    leal    -1(%rdx), %eax
    subl    %r8d, %eax
    leal    -1(%rdx), %ecx
    subl    %r9d, %ecx
.Lcr_compare:
    movq    (%rdi,%rax,8), %r11     # mat 源行
    movl    (%r11,%rcx,4), %eax
    cmpl    (%r10,%r9,4), %eax
    jne     .Lcr_no
    incl    %r9d
    jmp     .Lcr_col
.Lcr_next_row:
    incl    %r8d
    jmp     .Lcr_row
.Lcr_yes:
    movl    $1, %eax
    popq    %rbx
    ret
.Lcr_no:
    xorl    %eax, %eax
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits