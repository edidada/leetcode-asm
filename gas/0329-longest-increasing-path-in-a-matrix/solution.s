# LeetCode 329. Longest Increasing Path in a Matrix
# int longestIncreasingPath(int **matrix, int matrixSize, int *matrixColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 记忆化 DFS。

    .data
    .align 4
di329:   .long 1, -1, 0, 0
dj329:   .long 0, 0, 1, -1

    .bss
    .align 8
memo329:  .zero 160020
g329_mat: .zero 8
g329_m:   .zero 4
g329_n:   .zero 4
g329_i:   .zero 4
g329_j:   .zero 4
g329_b:   .zero 4

    .text
    .globl  longestIncreasingPath
    .type   longestIncreasingPath, @function
longestIncreasingPath:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, g329_mat(%rip)
    movl    %esi, g329_m(%rip)
    movl    (%rdx), %eax
    movl    %eax, g329_n(%rip)

    leaq    memo329(%rip), %rbx
    xorl    %ecx, %ecx
    movl    g329_m(%rip), %edx
    imull   g329_n(%rip), %edx
.Llip_z:
    cmpl    %edx, %ecx
    jge     .Llip_z_done
    movl    $0, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Llip_z
.Llip_z_done:
    movl    $0, g329_b(%rip)
    movl    $0, g329_i(%rip)
.Llip_i:
    movl    g329_i(%rip), %eax
    cmpl    g329_m(%rip), %eax
    jge     .Llip_i_done
    movl    $0, g329_j(%rip)
.Llip_j:
    movl    g329_j(%rip), %eax
    cmpl    g329_n(%rip), %eax
    jge     .Llip_j_done
    movl    g329_i(%rip), %edi
    movl    g329_j(%rip), %esi
    call    .Llip_dfs
    cmpl    g329_b(%rip), %eax
    jle     .Llip_j_next
    movl    %eax, g329_b(%rip)
.Llip_j_next:
    incl    g329_j(%rip)
    jmp     .Llip_j
.Llip_j_done:
    incl    g329_i(%rip)
    jmp     .Llip_i
.Llip_i_done:
    movl    g329_b(%rip), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Llip_dfs:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movl    %edi, %r13d
    movl    %esi, %r14d
    movl    g329_n(%rip), %eax
    movl    %r13d, %ecx
    imull   %eax, %ecx
    addl    %r14d, %ecx
    movl    %ecx, %r12d
    leaq    memo329(%rip), %rbx
    movl    (%rbx,%r12,4), %eax
    testl   %eax, %eax
    jnz     .Llip_ret

    movl    $1, %ebp
    movl    $0, (%rsp)
.Llip_dloop:
    movl    (%rsp), %eax
    cmpl    $4, %eax
    jge     .Llip_store
    leaq    di329(%rip), %rcx
    movl    (%rcx,%rax,4), %edx
    addl    %r13d, %edx
    leaq    dj329(%rip), %rcx
    movl    (%rcx,%rax,4), %ecx
    addl    %r14d, %ecx
    movl    %edx, 4(%rsp)
    movl    %ecx, 8(%rsp)
    cmpl    $0, %edx
    jl      .Llip_dnext
    cmpl    $0, %ecx
    jl      .Llip_dnext
    cmpl    g329_m(%rip), %edx
    jge     .Llip_dnext
    cmpl    g329_n(%rip), %ecx
    jge     .Llip_dnext
    movq    g329_mat(%rip), %rax
    movslq  %r13d, %r8
    movq    (%rax,%r8,8), %r8
    movl    (%r8,%r14,4), %r9d
    movslq  %edx, %r10
    movq    (%rax,%r10,8), %r10
    movslq  %ecx, %r11
    movl    (%r10,%r11,4), %r11d
    cmpl    %r9d, %r11d
    jle     .Llip_dnext
    movl    4(%rsp), %edi
    movl    8(%rsp), %esi
    call    .Llip_dfs
    incl    %eax
    cmpl    %ebp, %eax
    jle     .Llip_dnext
    movl    %eax, %ebp
.Llip_dnext:
    incl    (%rsp)
    jmp     .Llip_dloop
.Llip_store:
    movl    %ebp, (%rbx,%r12,4)
    movl    %ebp, %eax
.Llip_ret:
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   longestIncreasingPath, .-longestIncreasingPath

    .section .note.GNU-stack,"",@progbits