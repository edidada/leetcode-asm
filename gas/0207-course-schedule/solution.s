# LeetCode 207. Course Schedule
# bool canFinish(int numCourses, int **prerequisites, int prerequisitesSize, int *prerequisitesColSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 4
head207:  .zero 8020
indeg207: .zero 8020
to207:    .zero 20020
nxt207:   .zero 20020
q207:     .zero 8020
m207:     .zero 4

    .text
    .globl  canFinish
    .type   canFinish, @function
canFinish:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    movq    %rsi, %rbp
    movl    %edx, m207(%rip)
    leaq    head207(%rip), %r13
    leaq    indeg207(%rip), %r14
    leaq    to207(%rip), %r15
    leaq    nxt207(%rip), %rbx

    xorl    %ecx, %ecx
.Lcf_init:
    cmpl    %r12d, %ecx
    jge     .Lcf_init_done
    movl    $-1, (%r13,%rcx,4)
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lcf_init
.Lcf_init_done:
    xorl    %r11d, %r11d
.Lcf_edges:
    cmpl    m207(%rip), %r11d
    jge     .Lcf_edges_done
    movq    (%rbp,%r11,8), %rax
    movl    (%rax), %ecx
    movl    4(%rax), %edx
    movl    %ecx, (%r15,%r11,4)
    movl    (%r13,%rdx,4), %eax
    movl    %eax, (%rbx,%r11,4)
    movl    %r11d, (%r13,%rdx,4)
    incl    (%r14,%rcx,4)
    incl    %r11d
    jmp     .Lcf_edges
.Lcf_edges_done:
    leaq    q207(%rip), %r10
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lcf_zero:
    cmpl    %r12d, %ecx
    jge     .Lcf_zero_done
    cmpl    $0, (%r14,%rcx,4)
    jne     .Lcf_z_next
    movl    %ecx, (%r10,%rdx,4)
    incl    %edx
.Lcf_z_next:
    incl    %ecx
    jmp     .Lcf_zero
.Lcf_zero_done:
    xorl    %ecx, %ecx
    xorl    %r8d, %r8d
.Lcf_bfs:
    cmpl    %edx, %ecx
    jge     .Lcf_bfs_done
    movl    (%r10,%rcx,4), %r9d
    incl    %ecx
    incl    %r8d
    movl    (%r13,%r9,4), %eax
.Lcf_nb:
    cmpl    $-1, %eax
    je      .Lcf_bfs
    movl    (%r15,%rax,4), %esi
    decl    (%r14,%rsi,4)
    jnz     .Lcf_nb_next
    movl    %esi, (%r10,%rdx,4)
    incl    %edx
.Lcf_nb_next:
    movl    (%rbx,%rax,4), %eax
    jmp     .Lcf_nb
.Lcf_bfs_done:
    xorl    %eax, %eax
    cmpl    %r12d, %r8d
    jne     .Lcf_ret
    movl    $1, %eax
.Lcf_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   canFinish, .-canFinish

    .section .note.GNU-stack,"",@progbits