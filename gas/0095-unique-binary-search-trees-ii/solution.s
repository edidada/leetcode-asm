# LeetCode 95. Unique Binary Search Trees II
# struct TreeNode **generateTrees(int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# b95(lo, hi, &cnt) 返回该区间所有 BST 根节点指针的数组（malloc）。
# lo > hi 时返回长度为 1、内容为 NULL 的数组，父层可统一处理空子树。
# 结果条数 = Catalan(len)，由 c95（记忆化表）算出。

    .bss
    .align  8
c95_tab:
    .zero   16*8

    .text

# c95(n) -> rax = Catalan(n)
c95:
    pushq   %rbx
    subq    $32, %rsp
    movl    %edi, %ebx
    leaq    c95_tab(%rip), %rcx
    movq    (%rcx,%rbx,8), %rax
    testq   %rax, %rax
    jnz     .Lc95_ret
    testl   %ebx, %ebx
    jnz     .Lc95_rec
    movq    $1, %rax
    leaq    c95_tab(%rip), %rcx
    movq    %rax, (%rcx)
    jmp     .Lc95_ret
.Lc95_rec:
    movq    $0, (%rsp)
    movl    $0, 8(%rsp)
.Lc95_loop:
    movl    8(%rsp), %eax
    cmpl    %ebx, %eax
    jge     .Lc95_stored
    movl    %eax, %edi
    call    c95
    movq    %rax, 16(%rsp)
    movl    %ebx, %edi
    subl    8(%rsp), %edi
    decl    %edi
    call    c95
    imulq   16(%rsp), %rax
    addq    %rax, (%rsp)
    incl    8(%rsp)
    jmp     .Lc95_loop
.Lc95_stored:
    movq    (%rsp), %rax
    leaq    c95_tab(%rip), %rcx
    movq    %rax, (%rcx,%rbx,8)
.Lc95_ret:
    addq    $32, %rsp
    popq    %rbx
    ret

# b95(lo, hi, cnt_out) -> rax = struct TreeNode **
b95:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $56, %rsp

    movl    %edi, %r12d              # lo
    movl    %esi, %r13d              # hi
    movq    %rdx, 32(%rsp)           # cnt_out

    cmpl    %r13d, %r12d
    jle     .Lb95_nonempty
    movl    $8, %edi
    call    malloc@PLT
    movq    $0, (%rax)
    movq    32(%rsp), %rcx
    movl    $1, (%rcx)
    jmp     .Lb95_done

.Lb95_nonempty:
    xorq    %r14, %r14               # total
    movl    $0, 16(%rsp)             # t
.Lb95_tl:
    movl    16(%rsp), %eax
    movl    %r13d, %ecx
    subl    %r12d, %ecx
    cmpl    %ecx, %eax
    jg      .Lb95_tdone
    movl    %eax, %edi
    call    c95
    movq    %rax, (%rsp)
    movl    %r13d, %edi
    subl    %r12d, %edi
    subl    16(%rsp), %edi
    call    c95
    imulq   (%rsp), %rax
    addq    %rax, %r14
    incl    16(%rsp)
    jmp     .Lb95_tl
.Lb95_tdone:
    movq    %r14, %rdi
    shlq    $3, %rdi
    call    malloc@PLT
    movq    %rax, (%rsp)             # res
    movl    $0, 8(%rsp)              # cnt
    movl    $0, 16(%rsp)             # t
.Lb95_kl:
    movl    16(%rsp), %eax
    movl    %r13d, %ecx
    subl    %r12d, %ecx
    cmpl    %ecx, %eax
    jg      .Lb95_kdone
    movl    %r12d, %edx
    addl    %eax, %edx
    movl    %edx, 20(%rsp)           # k

    movl    %r12d, %edi
    movl    %edx, %esi
    decl    %esi
    leaq    24(%rsp), %rdx
    call    b95
    movq    %rax, %r14               # left
    movl    24(%rsp), %r15d          # lc

    movl    20(%rsp), %edi
    incl    %edi
    movl    %r13d, %esi
    leaq    28(%rsp), %rdx
    call    b95
    movq    %rax, %rbx               # right
    movl    28(%rsp), %ebp           # rc

    movl    $0, 36(%rsp)
.Lb95_il:
    movl    36(%rsp), %eax
    cmpl    %r15d, %eax
    jge     .Lb95_inext
    movl    $0, 40(%rsp)
.Lb95_jl:
    movl    40(%rsp), %eax
    cmpl    %ebp, %eax
    jge     .Lb95_jnext
    movl    $24, %edi
    call    malloc@PLT
    movl    20(%rsp), %edx
    movl    %edx, (%rax)             # val = k
    movl    36(%rsp), %ecx
    movslq  %ecx, %rcx
    movq    (%r14,%rcx,8), %rdx
    movq    %rdx, 8(%rax)            # left
    movl    40(%rsp), %ecx
    movslq  %ecx, %rcx
    movq    (%rbx,%rcx,8), %rdx
    movq    %rdx, 16(%rax)           # right
    movl    8(%rsp), %ecx
    movq    (%rsp), %rdx
    movslq  %ecx, %rcx
    movq    %rax, (%rdx,%rcx,8)
    incl    8(%rsp)
    incl    40(%rsp)
    jmp     .Lb95_jl
.Lb95_jnext:
    incl    36(%rsp)
    jmp     .Lb95_il
.Lb95_inext:
    movq    %r14, %rdi
    call    free@PLT
    movq    %rbx, %rdi
    call    free@PLT
    incl    16(%rsp)
    jmp     .Lb95_kl
.Lb95_kdone:
    movq    (%rsp), %rax
    movl    8(%rsp), %ecx
    movq    32(%rsp), %rdx
    movl    %ecx, (%rdx)
.Lb95_done:
    addq    $56, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .globl  generateTrees
    .type   generateTrees, @function
generateTrees:
    pushq   %rbx
    subq    $16, %rsp
    movq    %rsi, %rbx
    testl   %edi, %edi
    jle     .Lgt_zero
    movl    %edi, %esi
    decl    %esi
    movl    $1, %edi
    leaq    8(%rsp), %rdx
    call    b95
    movl    8(%rsp), %ecx
    movl    %ecx, (%rbx)
    jmp     .Lgt_ret
.Lgt_zero:
    movl    $0, (%rbx)
    movl    $8, %edi
    call    malloc@PLT
    movq    $0, (%rax)
.Lgt_ret:
    addq    $16, %rsp
    popq    %rbx
    ret
    .size   generateTrees, .-generateTrees

    .section .note.GNU-stack,"",@progbits
