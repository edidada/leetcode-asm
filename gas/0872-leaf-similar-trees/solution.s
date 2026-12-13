# LeetCode 872. Leaf-Similar Trees
# bool leafSimilar(struct TreeNode *root1, struct TreeNode *root2)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
leafA872:
    .zero 256*4
leafB872:
    .zero 256*4
cur872:
    .zero 8
cnt872:
    .zero 4
cntA872:
    .zero 4
cntB872:
    .zero 4

    .text
    .globl  leafSimilar
    .type   leafSimilar, @function
leafSimilar:
    pushq   %rbx
    movq    %rsi, %rbx
    leaq    leafA872(%rip), %rax
    movq    %rax, cur872(%rip)
    movl    $0, cnt872(%rip)
    call    .Lls_collect
    movl    cnt872(%rip), %eax
    movl    %eax, cntA872(%rip)
    movq    %rbx, %rdi
    leaq    leafB872(%rip), %rax
    movq    %rax, cur872(%rip)
    movl    $0, cnt872(%rip)
    call    .Lls_collect
    movl    cnt872(%rip), %eax
    movl    %eax, cntB872(%rip)
    cmpl    cntA872(%rip), %eax
    jne     .Lls_no
    leaq    leafA872(%rip), %r8
    leaq    leafB872(%rip), %r9
    xorl    %ecx, %ecx
.Lls_cmp:
    cmpl    %eax, %ecx
    jge     .Lls_yes
    movl    (%r8,%rcx,4), %edx
    cmpl    (%r9,%rcx,4), %edx
    jne     .Lls_no
    incl    %ecx
    jmp     .Lls_cmp
.Lls_yes:
    movl    $1, %eax
    popq    %rbx
    ret
.Lls_no:
    xorl    %eax, %eax
    popq    %rbx
    ret
.Lls_collect:
    testq   %rdi, %rdi
    jz      .Lls_r
    movq    8(%rdi), %rax
    orq     16(%rdi), %rax
    jnz     .Lls_rec
    movq    cur872(%rip), %r8
    movl    cnt872(%rip), %eax
    movl    (%rdi), %edx
    movl    %edx, (%r8,%rax,4)
    incl    %eax
    movl    %eax, cnt872(%rip)
    ret
.Lls_rec:
    pushq   %rdi
    movq    8(%rdi), %rdi
    call    .Lls_collect
    popq    %rdi
    movq    16(%rdi), %rdi
    call    .Lls_collect
.Lls_r:
    ret
    .size   leafSimilar, .-leafSimilar

    .section .note.GNU-stack,"",@progbits
