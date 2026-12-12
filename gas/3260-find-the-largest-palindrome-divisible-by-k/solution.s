# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3260. Find the Largest Palindrome Divisible by K
    # char *largestPalindrome(int n, int k)
    # 长度为 n 的最大回文数按 k 分类构造：
    #   k=1,3,9 : 全 9
    #   k=2     : 两端放 8（n=1 放 8）
    #   k=4     : 两端及次两端放 8（n=1 放 8）
    #   k=5     : 两端放 5（n=1 放 5）
    #   k=6     : n<=2 全 6；奇数长度 8+9^l+8+9^l+8，
    #             偶数长度 8+9^l+77+9^l+8 （l 见下方）
    #   k=8     : 两端各 3 位放 8（n<3 特判）
    #   k=7     : 先全 9，再在中心对称位置减去最小的 d 使模 7 为 0
    #
    # System V AMD64 ABI: edi = n, esi = k, 返回静态缓冲区指针 rax
    .bss
p_buf:
    .zero 100005 * 1
    .section .rodata
pow7:
    .byte 1, 3, 2, 6, 4, 5
    .text
    .globl largestPalindrome
largestPalindrome:
    pushq %rbx
    pushq %r12
    movl %edi, %r12d  # n
    movl %esi, %ebx  # k
    leaq p_buf(%rip), %rdi
    testl %r12d, %r12d
    jle .LlargestPalindromeempty
    # 先全部填 9
    movl %r12d, %ecx
    movb $57, %al
    rep stosb
    movb $0, (%rdi)
    leaq p_buf(%rip), %rdi
    cmpl $1, %ebx
    je .LlargestPalindromedone
    cmpl $3, %ebx
    je .LlargestPalindromedone
    cmpl $9, %ebx
    je .LlargestPalindromedone
    cmpl $2, %ebx
    je .LlargestPalindromek2
    cmpl $4, %ebx
    je .LlargestPalindromek4
    cmpl $5, %ebx
    je .LlargestPalindromek5
    cmpl $6, %ebx
    je .LlargestPalindromek6
    cmpl $7, %ebx
    je .LlargestPalindromek7
    cmpl $8, %ebx
    je .LlargestPalindromek8
    jmp .LlargestPalindromedone
.LlargestPalindromek2:
    cmpl $1, %r12d
    jne .LlargestPalindromek2_multi
    movb $56, (%rdi)
    jmp .LlargestPalindromedone
.LlargestPalindromek2_multi:
    movb $56, (%rdi)
    movl %r12d, %eax
    decl %eax
    movb $56, (%rdi,%rax,1)
    jmp .LlargestPalindromedone
.LlargestPalindromek4:
    cmpl $1, %r12d
    jne .LlargestPalindromek4_multi
    movb $56, (%rdi)
    jmp .LlargestPalindromedone
.LlargestPalindromek4_multi:
    movb $56, (%rdi)
    movb $56, 1(%rdi)
    movl %r12d, %eax
    decl %eax
    movb $56, (%rdi,%rax,1)
    movl %r12d, %eax
    subl $2, %eax
    movb $56, (%rdi,%rax,1)
    jmp .LlargestPalindromedone
.LlargestPalindromek5:
    cmpl $1, %r12d
    jne .LlargestPalindromek5_multi
    movb $53, (%rdi)
    jmp .LlargestPalindromedone
.LlargestPalindromek5_multi:
    movb $53, (%rdi)
    movl %r12d, %eax
    decl %eax
    movb $53, (%rdi,%rax,1)
    jmp .LlargestPalindromedone
.LlargestPalindromek6:
    cmpl $1, %r12d
    jne .LlargestPalindromek6_n2
    movb $54, (%rdi)
    jmp .LlargestPalindromedone
.LlargestPalindromek6_n2:
    cmpl $2, %r12d
    jne .LlargestPalindromek6_big
    movb $54, (%rdi)
    movb $54, 1(%rdi)
    jmp .LlargestPalindromedone
.LlargestPalindromek6_big:
    # n >= 3
    testl $1, %r12d
    jz .LlargestPalindromek6_even
    # 奇数长度：8 + 9^l + 8 + 9^l + 8，l = n/2 - 1
    movl %r12d, %eax
    shrl $1, %eax
    decl %eax  # l
    movb $56, (%rdi)
    movb $56, 1(%rdi,%rax,1)
    movl %r12d, %ecx
    decl %ecx
    movb $56, (%rdi,%rcx,1)
    jmp .LlargestPalindromedone
.LlargestPalindromek6_even:
    # 偶数长度：8 + 9^l + 77 + 9^l + 8，l = n/2 - 2
    movl %r12d, %eax
    shrl $1, %eax
    subl $2, %eax  # l
    movb $56, (%rdi)
    movb $55, 1(%rdi,%rax,1)
    movb $55, 2(%rdi,%rax,1)
    movl %r12d, %ecx
    decl %ecx
    movb $56, (%rdi,%rcx,1)
    jmp .LlargestPalindromedone
.LlargestPalindromek8:
    cmpl $1, %r12d
    jne .LlargestPalindromek8_n2
    movb $56, (%rdi)
    jmp .LlargestPalindromedone
.LlargestPalindromek8_n2:
    cmpl $2, %r12d
    jne .LlargestPalindromek8_big
    movb $56, (%rdi)
    movb $56, 1(%rdi)
    jmp .LlargestPalindromedone
.LlargestPalindromek8_big:
    movb $56, (%rdi)
    movb $56, 1(%rdi)
    movb $56, 2(%rdi)
    movl %r12d, %eax
    decl %eax
    movb $56, (%rdi,%rax,1)
    movl %r12d, %eax
    subl $2, %eax
    movb $56, (%rdi,%rax,1)
    movl %r12d, %eax
    subl $3, %eax
    movb $56, (%rdi,%rax,1)
    jmp .LlargestPalindromedone
.LlargestPalindromek7:
    # p = 10^n mod 7
    movl $1, %r8d
    xorl %ecx, %ecx
.LlargestPalindromep7_loop:
    cmpl %r12d, %ecx
    jge .LlargestPalindromep7_done
    imull $10, %r8d
    movl %r8d, %eax
    xorl %edx, %edx
    movl $7, %esi
    divl %esi
    movl %edx, %r8d
    incl %ecx
    jmp .LlargestPalindromep7_loop
.LlargestPalindromep7_done:
    movl %r8d, %r9d
    decl %r9d  # S = (10^n - 1) mod 7
    jns .LlargestPalindromes_ok
    addl $7, %r9d
.LlargestPalindromes_ok:
    testl %r9d, %r9d
    jz .LlargestPalindromedone  # 全 9 已经整除 7
    # 选择中心对称位置 i、j
    movl %r12d, %ecx
    shrl $1, %ecx
    testl $1, %r12d
    jz .LlargestPalindromeeven_n
    movl %ecx, %r10d  # 奇数长度：中心单格
    movl %ecx, %r11d
    jmp .LlargestPalindromecoord
.LlargestPalindromeeven_n:
    decl %ecx
    movl %ecx, %r10d  # i = n/2 - 1
    movl %r12d, %r11d
    decl %r11d
    subl %r10d, %r11d  # j = n - 1 - i
.LlargestPalindromecoord:
    leaq pow7(%rip), %rsi
    movl %r10d, %eax
    xorl %edx, %edx
    movl $6, %ecx
    divl %ecx
    movzbl (%rsi,%rdx,1), %r8d  # 10^i mod 7
    movl %r11d, %eax
    xorl %edx, %edx
    divl %ecx
    movzbl (%rsi,%rdx,1), %eax  # 10^j mod 7
    movl %r8d, %ecx
    cmpl %r11d, %r10d
    je .LlargestPalindromec_ok
    addl %eax, %ecx
    cmpl $7, %ecx
    jb .LlargestPalindromec_ok
    subl $7, %ecx
.LlargestPalindromec_ok:
    # 求最小 d in [1,6]，使 d*c ≡ S (mod 7)
    movl $1, %r8d
.LlargestPalindromesolve:
    movl %r8d, %eax
    imull %ecx, %eax
    xorl %edx, %edx
    movl $7, %esi
    divl %esi
    cmpl %r9d, %edx
    je .LlargestPalindromefound
    incl %r8d
    cmpl $6, %r8d
    jle .LlargestPalindromesolve
.LlargestPalindromefound:
    movl $57, %eax
    subl %r8d, %eax  # '9' - d
    movb %al, (%rdi,%r10,1)
    movb %al, (%rdi,%r11,1)
    jmp .LlargestPalindromedone
.LlargestPalindromeempty:
    movb $0, (%rdi)
.LlargestPalindromedone:
    leaq p_buf(%rip), %rax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

