# LeetCode 680. Valid Palindrome II
# bool validPalindrome(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 al
# 双指针；首次不匹配时分别尝试跳过左字符或右字符

    .text
    .globl  validPalindrome
    .type   validPalindrome, @function
validPalindrome:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    xorl    %eax, %eax
.Lvp2_find_end:
    cmpb    $0, (%rbx,%rax)
    je      .Lvp2_setup
    incl    %eax
    jmp     .Lvp2_find_end
.Lvp2_setup:
    xorl    %r12d, %r12d            # left
    leal    -1(%rax), %r13d         # right
.Lvp2_loop:
    cmpl    %r13d, %r12d
    jge     .Lvp2_true
    movb    (%rbx,%r12), %al
    cmpb    (%rbx,%r13), %al
    jne     .Lvp2_mismatch
    incl    %r12d
    decl    %r13d
    jmp     .Lvp2_loop
.Lvp2_mismatch:
    movq    %rbx, %rdi
    leal    1(%r12), %esi
    movl    %r13d, %edx
    call    .Lpal_range
    testb   %al, %al
    jnz     .Lvp2_true
    movq    %rbx, %rdi
    movl    %r12d, %esi
    leal    -1(%r13), %edx
    call    .Lpal_range
    testb   %al, %al
    jnz     .Lvp2_true
    xorl    %eax, %eax
    jmp     .Lvp2_done
.Lvp2_true:
    movl    $1, %eax
.Lvp2_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   validPalindrome, .-validPalindrome

# bool pal_range(char *s, int l, int r)
.Lpal_range:
    cmpl    %edx, %esi
    jge     .Lpr2_yes
    movb    (%rdi,%rsi), %al
    cmpb    (%rdi,%rdx), %al
    jne     .Lpr2_no
    incl    %esi
    decl    %edx
    jmp     .Lpal_range
.Lpr2_yes:
    movl    $1, %eax
    ret
.Lpr2_no:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits