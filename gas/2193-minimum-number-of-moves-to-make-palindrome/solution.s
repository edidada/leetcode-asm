# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2193. Minimum Number of Moves to Make Palindrome
    # int minMovesToMakePalindrome(char* s)
    #
    # 双指针贪心：左端字符在右侧找最近的同字符并冒泡到对称位置；
    # 若找不到（该字符就是唯一落单的中间字符），与右邻交换一次。
    .bss
buf93:
    .zero 2005 * 1
    .text
    .globl minMovesToMakePalindrome
minMovesToMakePalindrome:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    leaq buf93(%rip), %rbx
    xorl %ecx, %ecx
.LminMovesToMakePalindromecp:
    movzbl (%rdi,%rcx,1), %eax
    movb %al, (%rbx,%rcx,1)
    testl %eax, %eax
    jz .LminMovesToMakePalindromecpd
    incl %ecx
    jmp .LminMovesToMakePalindromecp
.LminMovesToMakePalindromecpd:
    movl %ecx, %r12d  # n
    xorl %r13d, %r13d  # moves
    xorl %r14d, %r14d  # i
.LminMovesToMakePalindromeouter:
    movl %r12d, %eax
    shrl $1, %eax
    cmpl %eax, %r14d
    jge .LminMovesToMakePalindromedone
    movl %r12d, %r15d
    decl %r15d
    subl %r14d, %r15d  # j = n-1-i
    movslq %r14d, %rax
    movzbl (%rbx,%rax,1), %r8d
    movslq %r15d, %rax
    movzbl (%rbx,%rax,1), %r9d
    cmpl %r9d, %r8d
    je .LminMovesToMakePalindromenexti
    # 从右往左找同字符
    movl %r15d, %ecx
    decl %ecx
.LminMovesToMakePalindromefind:
    cmpl %r14d, %ecx
    jle .LminMovesToMakePalindromelone
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %r9d
    cmpl %r8d, %r9d
    je .LminMovesToMakePalindromebubble
    decl %ecx
    jmp .LminMovesToMakePalindromefind
.LminMovesToMakePalindromelone:
    # s[i] 是落单的中间字符：与右邻交换
    movslq %r14d, %rax
    movzbl (%rbx,%rax,1), %r9d
    movzbl 1(%rbx,%rax,1), %r10d
    movb %r10b, (%rbx,%rax,1)
    movb %r9b, 1(%rbx,%rax,1)
    incl %r13d
    jmp .LminMovesToMakePalindromeouter
.LminMovesToMakePalindromebubble:
    movl %ecx, %ebp  # k
.LminMovesToMakePalindromebub:
    cmpl %r15d, %ebp
    jge .LminMovesToMakePalindromebubd
    movslq %ebp, %rax
    movzbl (%rbx,%rax,1), %r9d
    movzbl 1(%rbx,%rax,1), %r10d
    movb %r10b, (%rbx,%rax,1)
    movb %r9b, 1(%rbx,%rax,1)
    incl %ebp
    jmp .LminMovesToMakePalindromebub
.LminMovesToMakePalindromebubd:
    movl %r15d, %eax
    subl %ecx, %eax
    addl %eax, %r13d
.LminMovesToMakePalindromenexti:
    incl %r14d
    jmp .LminMovesToMakePalindromeouter
.LminMovesToMakePalindromedone:
    movl %r13d, %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

