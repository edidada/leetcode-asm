# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4030. Check ASCII Palindromic
    # bool isPalindromic(char *s)
    # 每个字符展开成 8 位（高位在前），整体比较首尾位是否回文。
    #
    # System V AMD64 ABI: rdi = s
    .text
    # bit_at(rdi=s, esi=pos) -> eax
bit_at:
    movl %esi, %eax
    shrl $3, %eax  # 字符下标
    movslq %eax, %rax
    movzbl (%rdi,%rax,1), %eax
    movl %esi, %ecx
    andl $7, %ecx  # 位偏移（0 表示最高位）
    movl $7, %edx
    subl %ecx, %edx
    movl %edx, %ecx
    shrl %cl, %eax
    andl $1, %eax
    ret
    .globl isPalindromic
isPalindromic:
    pushq %rbx
    pushq %r12
    movq %rdi, %r12
    xorl %ecx, %ecx
.LisPalindromiclen:
    cmpb $0, (%r12,%rcx,1)
    je .LisPalindromicscan
    incl %ecx
    jmp .LisPalindromiclen
.LisPalindromicscan:
    shll $3, %ecx  # 总位数
    xorl %ebx, %ebx  # 左指针
    movl %ecx, %r8d
    decl %r8d  # 右指针
.LisPalindromicloop:
    cmpl %r8d, %ebx
    jg .LisPalindromicyes
    movq %r12, %rdi
    movl %ebx, %esi
    call bit_at
    movl %eax, %r9d
    movq %r12, %rdi
    movl %r8d, %esi
    call bit_at
    cmpl %eax, %r9d
    jne .LisPalindromicno
    incl %ebx
    decl %r8d
    jmp .LisPalindromicloop
.LisPalindromicyes:
    movl $1, %eax
    jmp .LisPalindromicout
.LisPalindromicno:
    xorl %eax, %eax
.LisPalindromicout:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

