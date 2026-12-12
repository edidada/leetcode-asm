# LeetCode 830. Positions of Large Groups
# int **largeGroupPositions(char *s, int *returnSize, int **returnColumnSizes)
# 顺序扫描连续相同字符的区间，长度不小于 3 的记录为 [start, end]。
#
# System V AMD64 ABI: rdi = s, rsi = returnSize, rdx = returnColumnSizes

    .text
    .globl  largeGroupPositions
    .type   largeGroupPositions, @function
largeGroupPositions:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movq    %rsi, %r14              # returnSize
    movq    %rdx, %r15              # returnColumnSizes
    leaq    lg_data(%rip), %rbx
    leaq    lg_ptrs(%rip), %r13

    xorl    %r8d, %r8d              # 结果个数
    xorl    %ecx, %ecx              # 扫描下标
.Llg_loop:
    movzbl  (%r12,%rcx), %eax
    testl   %eax, %eax
    jz      .Llg_done
    movl    %ecx, %r9d              # 区间起点
    movl    %eax, %r10d             # 当前字符
.Llg_run:
    incl    %ecx
    movzbl  (%r12,%rcx), %eax
    testl   %eax, %eax
    jz      .Llg_runend
    cmpl    %r10d, %eax
    je      .Llg_run
.Llg_runend:
    movl    %ecx, %r11d
    subl    %r9d, %r11d             # 区间长度
    cmpl    $3, %r11d
    jl      .Llg_loop
    # 记录 [start, end]
    movslq  %r8d, %rax
    movl    %r8d, %edx
    shll    $1, %edx
    movslq  %edx, %rdx
    movl    %r9d, (%rbx,%rdx,4)
    leal    -1(%rcx), %r10d
    movl    %r10d, 4(%rbx,%rdx,4)
    leaq    (%rbx,%rdx,4), %r10
    movq    %r10, (%r13,%rax,8)
    leaq    lg_cols(%rip), %r10
    movl    $2, (%r10,%rax,4)
    incl    %r8d
    jmp     .Llg_loop

.Llg_done:
    movl    %r8d, (%r14)
    movq    %r10, (%r15)            # 这里 r10 最后一次是 cols 基址，重新加载
    leaq    lg_cols(%rip), %rax
    movq    %rax, (%r15)
    movq    %r13, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   largeGroupPositions, .-largeGroupPositions

    .bss
    .align  8
lg_data:
    .zero   8000
lg_cols:
    .zero   4000
lg_ptrs:
    .zero   8000

    .section .note.GNU-stack,"",@progbits
