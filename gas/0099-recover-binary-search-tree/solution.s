# LeetCode 99. Recover Binary Search Tree
# void recoverTree(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# TreeNode: val 0, left 8, right 16

    .text
    .globl  recoverTree
    .type   recoverTree, @function
recoverTree:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    $0, r9_cnt(%rip)
    call    .Lr9_walk

    movl    $-1, %r12d
    movl    $-1, %r13d
    xorl    %r15d, %r15d
    xorl    %r11d, %r11d
    xorl    %ebx, %ebx
    movl    r9_cnt(%rip), %r10d
    leaq    r9_nodes(%rip), %r9
.Lr9_scan:
    cmpl    %r10d, %ebx
    jge     .Lr9_sdone
    movslq  %ebx, %rcx
    movq    (%r9,%rcx,8), %rax
    testl   %r15d, %r15d
    jz      .Lr9_setprev
    movl    (%r11), %edx
    cmpl    (%rax), %edx
    jle     .Lr9_setprev
    cmpl    $-1, %r12d
    jne     .Lr9_havefirst
    leal    -1(%ebx), %r12d
.Lr9_havefirst:
    movl    %ebx, %r13d
.Lr9_setprev:
    movq    %rax, %r11
    movl    $1, %r15d
    incl    %ebx
    jmp     .Lr9_scan
.Lr9_sdone:
    cmpl    $0, %r12d
    jl      .Lr9_done
    cmpl    $0, %r13d
    jl      .Lr9_done
    leaq    r9_nodes(%rip), %r9
    movslq  %r12d, %rcx
    movq    (%r9,%rcx,8), %rax
    movslq  %r13d, %rcx
    movq    (%r9,%rcx,8), %rdx
    movl    (%rax), %ecx
    movl    (%rdx), %edi
    movl    %edi, (%rax)
    movl    %ecx, (%rdx)
.Lr9_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   recoverTree, .-recoverTree

# void Lr9_walk(struct TreeNode *node)
.Lr9_walk:
    testq   %rdi, %rdi
    jz      .Lr9_out
    pushq   %rbx
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    .Lr9_walk
    movl    r9_cnt(%rip), %eax
    leaq    r9_nodes(%rip), %rcx
    movslq  %eax, %rdx
    movq    %rbx, (%rcx,%rdx,8)
    incl    %eax
    movl    %eax, r9_cnt(%rip)
    movq    16(%rbx), %rdi
    call    .Lr9_walk
    popq    %rbx
.Lr9_out:
    ret

    .bss
    .align  8
r9_nodes:
    .zero   4096*8
r9_cnt:
    .zero   4

    .section .note.GNU-stack,"",@progbits
