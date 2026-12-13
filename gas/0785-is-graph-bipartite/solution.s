# LeetCode 785. Is Graph Bipartite?
# bool isBipartite(int **graph, int graphSize, int *graphColSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
color785:
    .zero 128*4
q785:
    .zero 256*4

    .text
    .globl  isBipartite
    .type   isBipartite, @function
isBipartite:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %rbp
    leaq    color785(%rip), %r14
    leaq    q785(%rip), %r15
    xorl    %ecx, %ecx
.Lbg_init:
    cmpl    %r13d, %ecx
    jge     .Lbg_initd
    movl    $-1, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lbg_init
.Lbg_initd:
    xorl    %ebx, %ebx
.Lbg_outer:
    cmpl    %r13d, %ebx
    jge     .Lbg_yes
    cmpl    $-1, (%r14,%rbx,4)
    jne     .Lbg_nexts
    movl    $0, (%r14,%rbx,4)
    movl    %ebx, (%r15)
    xorl    %r8d, %r8d
    movl    $1, %r9d
.Lbg_bfs:
    cmpl    %r9d, %r8d
    jge     .Lbg_nexts
    movl    (%r15,%r8,4), %r10d
    incl    %r8d
    movl    (%rbp,%r10,4), %r11d
    xorl    %ecx, %ecx
.Lbg_nei:
    cmpl    %r11d, %ecx
    jge     .Lbg_bfs
    movq    (%r12,%r10,8), %rax
    movl    (%rax,%rcx,4), %edx
    movl    (%r14,%rdx,4), %esi
    cmpl    $-1, %esi
    jne     .Lbg_hasc
    movl    (%r14,%r10,4), %eax
    xorl    $1, %eax
    movl    %eax, (%r14,%rdx,4)
    movl    %edx, (%r15,%r9,4)
    incl    %r9d
    jmp     .Lbg_nk
.Lbg_hasc:
    cmpl    (%r14,%r10,4), %esi
    je      .Lbg_no
.Lbg_nk:
    incl    %ecx
    jmp     .Lbg_nei
.Lbg_nexts:
    incl    %ebx
    jmp     .Lbg_outer
.Lbg_yes:
    movl    $1, %eax
    jmp     .Lbg_ret
.Lbg_no:
    xorl    %eax, %eax
.Lbg_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   isBipartite, .-isBipartite

    .section .note.GNU-stack,"",@progbits
