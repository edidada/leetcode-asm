# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1105. Filling Bookcase Shelves
    # int minHeightShelves(int** books, int booksSize, int* booksColSize, int shelfWidth)
    #
    # dp[i] = 前 i 本书的最小总高度。枚举最后一层的起始书 j，
    # 若 books[j..i-1] 的厚度和不超过 shelfWidth，则 dp[i] = min(dp[j] + max 高度)。
    .bss
    .balign 4
bk_dp:
    .zero 1005 * 4
    .text
    .globl minHeightShelves
minHeightShelves:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %ecx, %r13d
    leaq bk_dp(%rip), %r14
    movl $0, (%r14)
    movl $1, %r8d
.LminHeightShelvesi:
    cmpl %r12d, %r8d
    jg .LminHeightShelvesid
    movl $2147483647, %r9d
    xorl %r10d, %r10d
    xorl %r11d, %r11d
    movl %r8d, %ecx
    decl %ecx
.LminHeightShelvesj:
    testl %ecx, %ecx
    js .LminHeightShelvesjd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    addl (%rdx), %r10d
    cmpl %r13d, %r10d
    jg .LminHeightShelvesjd
    movl 4(%rdx), %eax
    cmpl %r11d, %eax
    jle .LminHeightShelvesnh
    movl %eax, %r11d
.LminHeightShelvesnh:
    movslq %ecx, %rax
    movl (%r14,%rax,4), %eax
    addl %r11d, %eax
    cmpl %r9d, %eax
    jge .LminHeightShelvesnn
    movl %eax, %r9d
.LminHeightShelvesnn:
    decl %ecx
    jmp .LminHeightShelvesj
.LminHeightShelvesjd:
    movslq %r8d, %rax
    movl %r9d, (%r14,%rax,4)
    incl %r8d
    jmp .LminHeightShelvesi
.LminHeightShelvesid:
    movslq %r12d, %rax
    movl (%r14,%rax,4), %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

