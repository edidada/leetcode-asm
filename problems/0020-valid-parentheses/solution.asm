; LeetCode 20. Valid Parentheses
; bool isValid(char *s)
; 用静态数组模拟栈，遇到左括号入栈，右括号检查栈顶。
;
; System V AMD64 ABI: rdi = s, 返回值 al

default rel

section .bss
paren_stack:
    resb 16384

section .text
global isValid
isValid:
    lea     r8, [rel paren_stack]
    xor     ecx, ecx                ; stack top

.loop:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .end_of_string

    cmp     al, '('
    je      .push
    cmp     al, '['
    je      .push
    cmp     al, '{'
    je      .push

    test    ecx, ecx
    jz      .false
    dec     ecx
    mov     dl, byte [r8 + rcx]

    cmp     al, ')'
    jne     .check_bracket
    cmp     dl, '('
    jne     .false
    jmp     .next

.check_bracket:
    cmp     al, ']'
    jne     .check_brace
    cmp     dl, '['
    jne     .false
    jmp     .next

.check_brace:
    cmp     dl, '{'
    jne     .false
    jmp     .next

.push:
    mov     byte [r8 + rcx], al
    inc     ecx

.next:
    inc     rdi
    jmp     .loop

.end_of_string:
    test    ecx, ecx
    sete    al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
