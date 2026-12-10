# LeetCode 2201. Count Artifacts That Can Be Extracted
# int digArtifacts(int n, int **artifacts, int artifactsSize,
#                  int *artifactsColSize, int **dig, int digSize,
#                  int *digColSize)
# 在 (n+1)x(n+1) 的静态网格上标记被挖开的格子，做二维前缀和，
# 然后对每个矩形判断其中被挖格子数是否等于矩形面积。
#
# System V AMD64 ABI: edi = n, rsi = artifacts, edx = artifactsSize,
#   rcx = artifactsColSize, r8 = dig, r9d = digSize, [rsp+8] = digColSize

    .text
    .globl  digArtifacts
    .type   digArtifacts, @function
digArtifacts:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movl    %edi, %ebx              # W = n + 1
    incl    %ebx
    movq    %rsi, %r12              # artifacts
    movq    %r8, %r13               # dig
    movl    %edx, (%rsp)            # artifactsSize
    movl    %edi, 4(%rsp)           # n
    movl    %r9d, %r15d             # digSize

    # 清空网格
    leaq    art_prefix(%rip), %rdi
    movl    %ebx, %eax
    imull   %ebx, %eax
    movl    %eax, %ecx
    xorl    %eax, %eax
    cld
    rep stosl

    # 标记被挖的格子（前缀和下标从 1 开始，所以 +1）
    xorl    %ebp, %ebp
.Lda_dig_loop:
    cmpl    %r15d, %ebp
    jge     .Lda_dig_done
    movq    (%r13,%rbp,8), %rax
    movl    (%rax), %ecx            # r
    movl    4(%rax), %edx           # c
    incl    %ecx
    incl    %edx
    movslq  %ecx, %rcx
    imulq   %rbx, %rcx
    movslq  %edx, %rdx
    addq    %rdx, %rcx
    leaq    art_prefix(%rip), %rax
    movl    $1, (%rax,%rcx,4)
    incl    %ebp
    jmp     .Lda_dig_loop
.Lda_dig_done:

    # 二维前缀和
    movl    $1, %ebp
.Lda_pi:
    cmpl    4(%rsp), %ebp
    jg      .Lda_pi_done
    movl    $1, %r10d
.Lda_pj:
    cmpl    4(%rsp), %r10d
    jg      .Lda_pj_done
    movslq  %ebp, %rcx
    imulq   %rbx, %rcx
    movslq  %r10d, %rdx
    addq    %rdx, %rcx              # idx
    leaq    art_prefix(%rip), %rdi
    movl    (%rdi,%rcx,4), %eax
    movq    %rcx, %r8
    subq    %rbx, %r8               # up
    addl    (%rdi,%r8,4), %eax
    movq    %rcx, %r9
    decq    %r9                     # left
    addl    (%rdi,%r9,4), %eax
    movq    %r8, %r9
    decq    %r9                     # up-left
    subl    (%rdi,%r9,4), %eax
    movl    %eax, (%rdi,%rcx,4)
    incl    %r10d
    jmp     .Lda_pj
.Lda_pj_done:
    incl    %ebp
    jmp     .Lda_pi
.Lda_pi_done:

    # 逐个 artifact 判断
    leaq    art_prefix(%rip), %r15
    xorl    %ebp, %ebp              # 序号
    xorl    %r14d, %r14d            # 答案
.Lda_art:
    cmpl    (%rsp), %ebp
    jge     .Lda_art_done
    movq    (%r12,%rbp,8), %rax
    movl    (%rax), %ecx            # r1
    movl    4(%rax), %edx           # c1
    movl    8(%rax), %r8d           # r2
    movl    12(%rax), %r9d          # c2

    incl    %r8d                    # i2 = r2 + 1
    incl    %r9d                    # j2 = c2 + 1

    movslq  %ecx, %rax
    imulq   %rbx, %rax              # r1 * W
    movslq  %r8d, %rsi
    imulq   %rbx, %rsi
    movslq  %r9d, %rdi
    addq    %rdi, %rsi              # A = i2*W + j2
    addq    %rax, %rdi              # B = r1*W + j2
    movslq  %edx, %r10              # c1
    movq    %r10, %r11
    addq    %rax, %r11              # D = r1*W + c1
    movslq  %r8d, %rdx
    imulq   %rbx, %rdx
    addq    %r10, %rdx              # C = i2*W + c1

    movl    (%r15,%rsi,4), %eax
    subl    (%r15,%rdi,4), %eax
    subl    (%r15,%rdx,4), %eax
    addl    (%r15,%r11,4), %eax

    subl    %ecx, %r8d              # 高
    subl    %r10d, %r9d             # 宽
    imull   %r9d, %r8d
    cmpl    %r8d, %eax
    jne     .Lda_next_art
    incl    %r14d
.Lda_next_art:
    incl    %ebp
    jmp     .Lda_art

.Lda_art_done:
    movl    %r14d, %eax
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   digArtifacts, .-digArtifacts

    .bss
    .align  4
art_prefix:
    .zero   4008004

    .section .note.GNU-stack,"",@progbits