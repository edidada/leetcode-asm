# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1328. Break a Palindrome
    # char* breakPalindrome(char* palindrome)
    #
    # 长度为 1 直接返回空串；否则把前半部分第一个非 'a' 改成 'a'；
    # 若前半部分全是 'a'，把最后一个字符改成 'b'。
    .section .rodata
empty28:
    .byte 0
    .text
    .globl breakPalindrome
breakPalindrome:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    xorl %r12d, %r12d
.LbreakPalindromelen:
    cmpb $0, (%rbx,%r12,1)
    je .LbreakPalindromego
    incl %r12d
    jmp .LbreakPalindromelen
.LbreakPalindromego:
    cmpl $1, %r12d
    jle .LbreakPalindromeempty
    movl %r12d, %ecx
    shrl $1, %ecx  # 前半长度
    xorl %edx, %edx
.LbreakPalindromef:
    cmpl %ecx, %edx
    jge .LbreakPalindromelastb
    cmpb $97, (%rbx,%rdx,1)
    je .LbreakPalindromen
    movb $97, (%rbx,%rdx,1)
    movq %rbx, %rax
    jmp .LbreakPalindromeout
.LbreakPalindromen:
    incl %edx
    jmp .LbreakPalindromef
.LbreakPalindromelastb:
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movb $98, (%rbx,%rax,1)
    movq %rbx, %rax
    jmp .LbreakPalindromeout
.LbreakPalindromeempty:
    leaq empty28(%rip), %rax
.LbreakPalindromeout:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

