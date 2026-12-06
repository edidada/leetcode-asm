; LeetCode 2116. Check if a Parentheses String Can Be Valid
; bool canBeValid(char *s, char *locked)
; 正向贪心：可改字符或 '(' 都当作左括号，保证任意前缀左括号不少于右括号；
; 反向贪心：可改字符或 ')' 都当作右括号，保证任意后缀右括号不少于左括号。
;
; System V AMD64 ABI: rdi = s, rsi = locked

default rel

section .text
global canBeValid
canBeValid:
    xor     ecx, ecx
.len_loop:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len_loop
.len_done:
    test    ecx, 1
    jnz     .false

    ; 正向
    xor     edx, edx                ; balance
    xor     r8d, r8d                ; i
.fwd:
    cmp     r8d, ecx
    jge     .bwd_init
    cmp     byte [rsi + r8], '0'
    je      .f_open
    cmp     byte [rdi + r8], '('
    je      .f_open
    dec     edx
    js      .false
    jmp     .f_next
.f_open:
    inc     edx
.f_next:
    inc     r8d
    jmp     .fwd

    ; 反向
.bwd_init:
    xor     edx, edx
    mov     r8d, ecx
    dec     r8d
.bwd:
    test    r8d, r8d
    js      .true
    cmp     byte [rsi + r8], '0'
    je      .b_open
    cmp     byte [rdi + r8], ')'
    je      .b_open
    dec     edx
    js      .false
    jmp     .b_next
.b_open:
    inc     edx
.b_next:
    dec     r8d
    jmp     .bwd

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
