# LeetCode 2116. Check if a Parentheses String Can Be Valid
# bool canBeValid(char *s, char *locked)
# 正向贪心：可改字符或左括号都当作左括号，保证任意前缀左括号不少于右括号；
# 反向贪心：可改字符或右括号都当作右括号，保证任意后缀右括号不少于左括号。
#
# System V AMD64 ABI: rdi = s, rsi = locked

    .text
    .globl  canBeValid
    .type   canBeValid, @function
canBeValid:
    xorl    %ecx, %ecx
.Lcv_len_loop:
    cmpb    $0, (%rdi,%rcx)
    je      .Lcv_len_done
    incl    %ecx
    jmp     .Lcv_len_loop
.Lcv_len_done:
    testl   $1, %ecx
    jnz     .Lcv_false

    # 正向
    xorl    %edx, %edx              # balance
    xorl    %r8d, %r8d              # i
.Lcv_fwd:
    cmpl    %ecx, %r8d
    jge     .Lcv_bwd_init
    cmpb    $48, (%rsi,%r8)         # '0'
    je      .Lcv_f_open
    cmpb    $40, (%rdi,%r8)         # '('
    je      .Lcv_f_open
    decl    %edx
    js      .Lcv_false
    jmp     .Lcv_f_next
.Lcv_f_open:
    incl    %edx
.Lcv_f_next:
    incl    %r8d
    jmp     .Lcv_fwd

    # 反向
.Lcv_bwd_init:
    xorl    %edx, %edx
    movl    %ecx, %r8d
    decl    %r8d
.Lcv_bwd:
    testl   %r8d, %r8d
    js      .Lcv_true
    cmpb    $48, (%rsi,%r8)
    je      .Lcv_b_open
    cmpb    $41, (%rdi,%r8)         # ')'
    je      .Lcv_b_open
    decl    %edx
    js      .Lcv_false
    jmp     .Lcv_b_next
.Lcv_b_open:
    incl    %edx
.Lcv_b_next:
    decl    %r8d
    jmp     .Lcv_bwd

.Lcv_true:
    movl    $1, %eax
    ret
.Lcv_false:
    xorl    %eax, %eax
    ret
    .size   canBeValid, .-canBeValid

    .section .note.GNU-stack,"",@progbits