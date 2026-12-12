# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2217. Find Palindrome With Fixed Length
    # long long* kthPalindrome(int* queries, int queriesSize, int intLength, int* returnSize)
    #
    # 长度 L 的回文由前 h=(L+1)/2 位唯一确定：第 k 个的前半段是 10^(h-1)+k-1。
    # 前半段拆位后镜像拼回（L 为奇数时跳过末位），总数 9*10^(h-1) 之外返回 -1。
    .bss
res17:
    .zero 50005 * 8
dig17:
    .zero 16 * 8
    .text
    .globl kthPalindrome
kthPalindrome:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # queries
    movl %esi, %r12d  # m
    movl %edx, %r13d  # intLength
    movq %rcx, %r15  # returnSize
    movl %r12d, (%r15)
    movl %r13d, %eax
    incl %eax
    shrl $1, %eax
    movl %eax, %r14d  # h
    movq $1, %r8  # base = 10^(h-1)
    movl $1, %ecx
.LkthPalindromep10:
    cmpl %r14d, %ecx
    jge .LkthPalindromep10d
    imulq $10, %r8, %r8
    incl %ecx
    jmp .LkthPalindromep10
.LkthPalindromep10d:
    movq %r8, %r9
    imulq $9, %r9, %r9  # 可用个数
    xorl %ebp, %ebp
.LkthPalindromeq:
    cmpl %r12d, %ebp
    jge .LkthPalindromedone
    movslq %ebp, %rax
    movslq (%rbx,%rax,4), %r10  # k
    leaq res17(%rip), %r11
    cmpq %r9, %r10
    jg .LkthPalindromeneg
    movq %r8, %rax
    addq %r10, %rax
    decq %rax  # x
    # 拆位（大端）
    leaq dig17(%rip), %rdi
    movl %r14d, %ecx
    decl %ecx
    movq $10, %r10
.LkthPalindromedig:
    xorl %edx, %edx
    divq %r10
    movslq %ecx, %rsi
    movq %rdx, (%rdi,%rsi,8)
    decl %ecx
    jns .LkthPalindromedig
    # 拼前半段
    xorq %rax, %rax
    xorl %ecx, %ecx
.LkthPalindromef1:
    cmpl %r14d, %ecx
    jge .LkthPalindromef1d
    imulq $10, %rax, %rax
    movslq %ecx, %rdx
    addq (%rdi,%rdx,8), %rax
    incl %ecx
    jmp .LkthPalindromef1
.LkthPalindromef1d:
    # 镜像起始下标：L 偶数从 h-1，奇数从 h-2
    movl %r14d, %edx
    decl %edx
    movl %r13d, %r10d
    andl $1, %r10d
    testl %r10d, %r10d
    jz .LkthPalindromem2
    decl %edx
.LkthPalindromem2:
.LkthPalindromef2:
    cmpl $0, %edx
    jl .LkthPalindromef2d
    imulq $10, %rax, %rax
    movslq %edx, %rsi
    addq (%rdi,%rsi,8), %rax
    decl %edx
    jmp .LkthPalindromef2
.LkthPalindromef2d:
    movslq %ebp, %rdx
    movq %rax, (%r11,%rdx,8)
    jmp .LkthPalindromenxq
.LkthPalindromeneg:
    movslq %ebp, %rdx
    movq $-1, (%r11,%rdx,8)
.LkthPalindromenxq:
    incl %ebp
    jmp .LkthPalindromeq
.LkthPalindromedone:
    leaq res17(%rip), %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

