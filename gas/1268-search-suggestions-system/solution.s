# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1268. Search Suggestions System
    # char*** suggestedProducts(char** products, int productsSize, char* searchWord,
    #                           int* returnSize, int** returnColumnSizes)
    #
    # 商品按字典序排序；对每个前缀二分出第一个不小于该前缀的位置，
    # 再往后取最多 3 个满足前缀的字符串。
    .text
    # int str_cmp(const void* a, const void* b)
str_cmp:
    pushq %rbx
    movq (%rdi), %rbx
    movq (%rsi), %rdx
.Lstr_cmpl:
    movzbl (%rbx), %eax
    movzbl (%rdx), %ecx
    cmpl %ecx, %eax
    jne .Lstr_cmpd
    testl %eax, %eax
    jz .Lstr_cmpd
    incq %rbx
    incq %rdx
    jmp .Lstr_cmpl
.Lstr_cmpd:
    subl %ecx, %eax
    popq %rbx
    ret
    # int cmp_pre(char* s /*rdi*/, char* pre /*rsi*/, int len /*edx*/)
cmp_pre:
    xorl %ecx, %ecx
.Lcmp_prel:
    cmpl %edx, %ecx
    jge .Lcmp_preeq
    movzbl (%rdi,%rcx,1), %eax
    movzbl (%rsi,%rcx,1), %r11d
    cmpl %r11d, %eax
    jne .Lcmp_pred
    testl %eax, %eax
    jz .Lcmp_preeq
    incl %ecx
    jmp .Lcmp_prel
.Lcmp_preeq:
    xorl %eax, %eax
    ret
.Lcmp_pred:
    subl %r11d, %eax
    ret
    .globl suggestedProducts
suggestedProducts:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx  # products
    movl %esi, %r12d  # n
    movq %rdx, %r13  # searchWord
    movq %rcx, %r14  # returnSize
    movq %r8, %r15  # returnColumnSizes
    xorl %ebp, %ebp
.LsuggestedProductsslf:
    cmpb $0, (%r13,%rbp,1)
    je .LsuggestedProductssld
    incl %ebp
    jmp .LsuggestedProductsslf
.LsuggestedProductssld:
    movl %ebp, 36(%rsp)  # rows
    movslq %r12d, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, (%rsp)  # sorted
    xorl %ecx, %ecx
.LsuggestedProductscp:
    cmpl %r12d, %ecx
    jge .LsuggestedProductsgo
    movq (%rbx,%rcx,8), %rax
    movq (%rsp), %rdx
    movq %rax, (%rdx,%rcx,8)
    incl %ecx
    jmp .LsuggestedProductscp
.LsuggestedProductsgo:
    movq (%rsp), %rdi
    movslq %r12d, %rsi
    movl $8, %edx
    leaq str_cmp(%rip), %rcx
    call qsort@PLT
    movslq %ebp, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, 8(%rsp)  # data
    movslq %ebp, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, 16(%rsp)  # rcs
    movl %ebp, (%r14)
    movq %rax, (%r15)
    movl $1, 24(%rsp)  # len
.LsuggestedProductsll:
    movl 24(%rsp), %eax
    cmpl 36(%rsp), %eax
    jg .LsuggestedProductsfini
    movl $24, %edi
    call malloc@PLT
    movl 24(%rsp), %ecx
    decl %ecx
    movslq %ecx, %rcx
    movq 8(%rsp), %rdx
    movq %rax, (%rdx,%rcx,8)
    xorl %r8d, %r8d
    movl %r12d, %r9d
.LsuggestedProductslb:
    cmpl %r9d, %r8d
    jge .LsuggestedProductslbd
    leal (%r8d,%r9d,1), %r10d
    sarl $1, %r10d
    movslq %r10d, %rcx
    movq (%rsp), %rdi
    movq (%rdi,%rcx,8), %rdi
    movq %r13, %rsi
    movl 24(%rsp), %edx
    call cmp_pre
    testl %eax, %eax
    jl .LsuggestedProductslbup
    movl %r10d, %r9d
    jmp .LsuggestedProductslb
.LsuggestedProductslbup:
    leal 1(%r10d), %r8d
    jmp .LsuggestedProductslb
.LsuggestedProductslbd:
    movl %r8d, 28(%rsp)
    movl $0, 32(%rsp)
.LsuggestedProductscoll:
    movl 32(%rsp), %eax
    cmpl $3, %eax
    jge .LsuggestedProductscolld
    movl 28(%rsp), %eax
    cmpl %r12d, %eax
    jge .LsuggestedProductscolld
    movslq %eax, %rcx
    movq (%rsp), %rdi
    movq (%rdi,%rcx,8), %rdi
    movq %r13, %rsi
    movl 24(%rsp), %edx
    call cmp_pre
    testl %eax, %eax
    jne .LsuggestedProductscolld
    movl 28(%rsp), %eax
    movslq %eax, %rcx
    movq (%rsp), %rax
    movq (%rax,%rcx,8), %rdi  # s
    movl 24(%rsp), %eax
    decl %eax
    movslq %eax, %rax
    movq 8(%rsp), %rdx
    movq (%rdx,%rax,8), %rdx  # 该行数组
    movslq 32(%rsp), %rcx
    movq %rdi, (%rdx,%rcx,8)
    incl 32(%rsp)
    incl 28(%rsp)
    jmp .LsuggestedProductscoll
.LsuggestedProductscolld:
    movl 24(%rsp), %eax
    decl %eax
    movslq %eax, %rcx
    movq 16(%rsp), %rdx
    movl 32(%rsp), %eax
    movl %eax, (%rdx,%rcx,4)
    incl 24(%rsp)
    jmp .LsuggestedProductsll
.LsuggestedProductsfini:
    movq 8(%rsp), %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

