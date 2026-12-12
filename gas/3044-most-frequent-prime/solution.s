# LeetCode 3044. Most Frequent Prime
# int mostFrequentPrime(int **mat, int matSize, int *matColSize)
# 从每个格子出发，沿 8 个方向不断拼接数字，统计大于 10 的素数出现次数，
# 返回出现次数最多的素数；次数相同返回较大的素数。
#
# System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize, 返回值 eax

    .text
    .globl  mostFrequentPrime
    .type   mostFrequentPrime, @function
mostFrequentPrime:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $40, %rsp

    movq    %rdi, %r12              # mat
    movl    %esi, %r13d             # 行数
    movl    (%rdx), %r14d           # 列数

    leaq    mfp_counts(%rip), %rdi
    xorl    %eax, %eax
    movl    $1000000, %ecx
    cld
    rep stosl                       # 清空计数表

    xorl    %ebp, %ebp              # 最大频次
    movl    $-1, %ebx               # 对应的素数
    xorl    %r15d, %r15d            # 行

.Lmfp_row_loop:
    cmpl    %r13d, %r15d
    jge     .Lmfp_finish
    movl    $0, (%rsp)              # 列
.Lmfp_col_loop:
    movl    (%rsp), %eax
    cmpl    %r14d, %eax
    jge     .Lmfp_next_row
    movl    $0, 4(%rsp)             # 方向
.Lmfp_dir_loop:
    cmpl    $8, 4(%rsp)
    jge     .Lmfp_next_col

    movl    4(%rsp), %eax
    leaq    mfp_dx(%rip), %rdx
    movl    (%rdx,%rax,4), %ecx
    leaq    mfp_dy(%rip), %rdx
    movl    (%rdx,%rax,4), %edx

    movl    %r15d, %eax
    addl    %ecx, %eax
    movl    %eax, 8(%rsp)           # 当前行
    movl    (%rsp), %eax
    addl    %edx, %eax
    movl    %eax, 12(%rsp)          # 当前列

    movq    (%r12,%r15,8), %rax
    movl    (%rsp), %edx
    movl    (%rax,%rdx,4), %eax
    movl    %eax, 16(%rsp)          # 初始数字

.Lmfp_walk:
    cmpl    $0, 8(%rsp)
    jl      .Lmfp_dir_done
    movl    8(%rsp), %eax
    cmpl    %r13d, %eax
    jge     .Lmfp_dir_done
    cmpl    $0, 12(%rsp)
    jl      .Lmfp_dir_done
    movl    12(%rsp), %eax
    cmpl    %r14d, %eax
    jge     .Lmfp_dir_done

    movl    8(%rsp), %eax
    movq    (%r12,%rax,8), %rax
    movl    12(%rsp), %edx
    movl    (%rax,%rdx,4), %edx
    movl    16(%rsp), %eax
    imull   $10, %eax
    addl    %edx, %eax
    movl    %eax, 16(%rsp)          # 拼接一位

    cmpl    $10, %eax
    jle     .Lmfp_advance           # 只统计大于 10 的数
    movl    %eax, %edi
    call    .Lmfp_is_prime
    testl   %eax, %eax
    jz      .Lmfp_advance

    movl    16(%rsp), %eax
    leaq    mfp_counts(%rip), %rdx
    incl    (%rdx,%rax,4)
    movl    (%rdx,%rax,4), %ecx
    cmpl    %ebp, %ecx
    jg      .Lmfp_update
    jl      .Lmfp_advance
    cmpl    %ebx, %eax
    jle     .Lmfp_advance
.Lmfp_update:
    movl    %ecx, %ebp
    movl    %eax, %ebx

.Lmfp_advance:
    movl    4(%rsp), %eax
    leaq    mfp_dx(%rip), %rdx
    movl    (%rdx,%rax,4), %ecx
    addl    %ecx, 8(%rsp)
    leaq    mfp_dy(%rip), %rdx
    movl    (%rdx,%rax,4), %ecx
    addl    %ecx, 12(%rsp)
    jmp     .Lmfp_walk

.Lmfp_dir_done:
    incl    4(%rsp)
    jmp     .Lmfp_dir_loop
.Lmfp_next_col:
    incl    (%rsp)
    jmp     .Lmfp_col_loop
.Lmfp_next_row:
    incl    %r15d
    jmp     .Lmfp_row_loop

.Lmfp_finish:
    movl    %ebx, %eax
    addq    $40, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   mostFrequentPrime, .-mostFrequentPrime

# edi = value -> eax = 1 表示素数
.Lmfp_is_prime:
    pushq   %rbx
    cmpl    $2, %edi
    jl      .Lmfp_no
    movl    %edi, %ebx
    movl    $2, %ecx
.Lmfp_p_loop:
    movl    %ecx, %eax
    imull   %ecx, %eax
    cmpl    %ebx, %eax
    jg      .Lmfp_yes
    movl    %ebx, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jz      .Lmfp_no
    incl    %ecx
    jmp     .Lmfp_p_loop
.Lmfp_yes:
    movl    $1, %eax
    popq    %rbx
    ret
.Lmfp_no:
    xorl    %eax, %eax
    popq    %rbx
    ret

    .bss
    .align  4
mfp_counts:
    .zero   4000000

    .section .rodata
    .align  4
mfp_dx:
    .long   1, 1, 0, -1, -1, -1, 0, 1
mfp_dy:
    .long   0, 1, 1, 1, 0, -1, -1, -1

    .section .note.GNU-stack,"",@progbits