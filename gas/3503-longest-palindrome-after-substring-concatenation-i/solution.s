# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3503. Longest Palindrome After Substring Concatenation I
    # int longestPalindrome(char *s, char *t)
    # s、t 长度不超过 30，枚举两串的所有子串（可为空），拼接后判断回文，取最大长度。
    #
    # System V AMD64 ABI: rdi = s, rsi = t
    .bss
    .balign 1
lp_buf:
    .zero 64 * 1
    .text
    .globl longestPalindrome
longestPalindrome:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movq %rsi, %r13  # t
    leaq lp_buf(%rip), %rbx
    # 清空静态缓冲区
    xorl %ecx, %ecx
.LlongestPalindromeclear_buf:
    cmpl $64, %ecx
    jge .LlongestPalindromeclear_done
    movb $0, (%rbx,%rcx,1)
    incl %ecx
    jmp .LlongestPalindromeclear_buf
.LlongestPalindromeclear_done:
    # 求长度
    xorl %r14d, %r14d
.LlongestPalindromelen_s:
    cmpb $0, (%r12,%r14,1)
    je .LlongestPalindromelen_s_done
    incl %r14d
    jmp .LlongestPalindromelen_s
.LlongestPalindromelen_s_done:
    xorl %r15d, %r15d
.LlongestPalindromelen_t:
    cmpb $0, (%r13,%r15,1)
    je .LlongestPalindromelen_t_done
    incl %r15d
    jmp .LlongestPalindromelen_t
.LlongestPalindromelen_t_done:
    movl $1, %ebp  # 至少可以取一个字符
    xorl %r8d, %r8d  # si
.LlongestPalindromesi_loop:
    cmpl %r14d, %r8d
    jg .LlongestPalindromedone
    movl %r8d, %r9d  # sj
.LlongestPalindromesj_loop:
    cmpl %r14d, %r9d
    jg .LlongestPalindromesi_next
    xorl %r10d, %r10d  # ti
.LlongestPalindrometi_loop:
    cmpl %r15d, %r10d
    jg .LlongestPalindromesj_next
    movl %r10d, %r11d  # tj
.LlongestPalindrometj_loop:
    cmpl %r15d, %r11d
    jg .LlongestPalindrometi_next
    movl %r9d, %edx
    subl %r8d, %edx  # len(s 子串)
    movl %r11d, %eax
    subl %r10d, %eax  # len(t 子串)
    addl %eax, %edx  # 总长
    cmpl %ebp, %edx
    jle .LlongestPalindrometj_next
    # 拼接 s[si..sj) 与 t[ti..tj)
    xorl %ecx, %ecx  # 写入位置
.LlongestPalindromecopy_s:
    movl %r9d, %eax
    subl %r8d, %eax
    cmpl %eax, %ecx
    jge .LlongestPalindromecopy_t_start
    leal (%r8d,%ecx,1), %esi
    movslq %esi, %rsi
    movb (%r12,%rsi,1), %al
    movb %al, (%rbx,%rcx,1)
    incl %ecx
    jmp .LlongestPalindromecopy_s
.LlongestPalindromecopy_t_start:
    xorl %esi, %esi
.LlongestPalindromecopy_t:
    movl %r11d, %eax
    subl %r10d, %eax
    cmpl %eax, %esi
    jge .LlongestPalindromebuilt
    leal (%r10d,%esi,1), %eax
    movslq %eax, %rax
    movb (%r13,%rax,1), %al
    movb %al, (%rbx,%rcx,1)
    incl %ecx
    incl %esi
    jmp .LlongestPalindromecopy_t
.LlongestPalindromebuilt:
    xorl %ecx, %ecx
    movl %edx, %esi
    decl %esi
.LlongestPalindromepal:
    cmpl %esi, %ecx
    jge .LlongestPalindromepal_ok
    movb (%rbx,%rcx,1), %al
    cmpb (%rbx,%rsi,1), %al
    jne .LlongestPalindrometj_next
    incl %ecx
    decl %esi
    jmp .LlongestPalindromepal
.LlongestPalindromepal_ok:
    movl %edx, %ebp
.LlongestPalindrometj_next:
    incl %r11d
    jmp .LlongestPalindrometj_loop
.LlongestPalindrometi_next:
    incl %r10d
    jmp .LlongestPalindrometi_loop
.LlongestPalindromesj_next:
    incl %r9d
    jmp .LlongestPalindromesj_loop
.LlongestPalindromesi_next:
    incl %r8d
    jmp .LlongestPalindromesi_loop
.LlongestPalindromedone:
    movl %ebp, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

