; LeetCode 856. Score of Parentheses
; int scoreOfParentheses(char* s)
;
; 栈：'(' 压 0；')' 弹出 v，若 v==0 则该对得 1，否则 2v，累加到新的栈顶。

%define MAXN 1000

section .bss
align 4
stk: resd MAXN

section .text
global scoreOfParentheses
scoreOfParentheses:
    lea     r8, [rel stk]
    xor     r9d, r9d           ; sp
    xor     ecx, ecx
.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .done
    cmp     eax, '('
    jne     .close
    movsxd  rax, r9d
    mov     dword [r8 + rax*4], 0
    inc     r9d
    inc     ecx
    jmp     .loop
.close:
    dec     r9d
    movsxd  rax, r9d
    mov     eax, [r8 + rax*4]
    test    eax, eax
    jnz     .dbl
    mov     eax, 1
    jmp     .acc
.dbl:
    add     eax, eax
.acc:
    test    r9d, r9d
    jz      .pushback
    movsxd  rdx, r9d
    add     [r8 + rdx*4 - 4], eax
    inc     ecx
    jmp     .loop
.pushback:
    mov     dword [r8], eax
    mov     r9d, 1
    inc     ecx
    jmp     .loop
.done:
    mov     eax, [r8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits