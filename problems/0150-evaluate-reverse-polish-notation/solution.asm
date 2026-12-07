; LeetCode 150. Evaluate Reverse Polish Notation
; int evalRPN(char **tokens, int tokensSize)
; 整数栈 + 手写解析。
;
; System V AMD64 ABI: rdi = tokens, esi = n

default rel

section .bss
align 4
rpn_stack:
    resd 4096

section .text
global evalRPN
evalRPN:
    push    rbx
    push    rbp
    push    r12
    lea     r9, [rel rpn_stack]
    xor     r8d, r8d
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r10, qword [rdi + rcx * 8]
    cmp     byte [r10 + 1], 0
    jne     .number
    movzx   edx, byte [r10]
    cmp     edx, 43
    je      .add
    cmp     edx, 45
    je      .sub
    cmp     edx, 42
    je      .mul
    cmp     edx, 47
    je      .div
    jmp     .number
.number:
    xor     eax, eax
    xor     r11d, r11d
    movzx   edx, byte [r10]
    cmp     edx, 45
    jne     .digits
    mov     r11d, 1
    inc     r10
.digits:
    movzx   edx, byte [r10]
    test    edx, edx
    jz      .push
    sub     edx, 48
    imul    eax, eax, 10
    add     eax, edx
    inc     r10
    jmp     .digits
.push:
    test    r11d, r11d
    jz      .store
    neg     eax
.store:
    mov     dword [r9 + r8 * 4], eax
    inc     r8d
    jmp     .next
.add:
    dec     r8d
    mov     ebx, dword [r9 + r8 * 4]
    dec     r8d
    mov     eax, dword [r9 + r8 * 4]
    add     eax, ebx
    mov     dword [r9 + r8 * 4], eax
    inc     r8d
    jmp     .next
.sub:
    dec     r8d
    mov     ebx, dword [r9 + r8 * 4]
    dec     r8d
    mov     eax, dword [r9 + r8 * 4]
    sub     eax, ebx
    mov     dword [r9 + r8 * 4], eax
    inc     r8d
    jmp     .next
.mul:
    dec     r8d
    mov     ebx, dword [r9 + r8 * 4]
    dec     r8d
    mov     eax, dword [r9 + r8 * 4]
    imul    eax, ebx
    mov     dword [r9 + r8 * 4], eax
    inc     r8d
    jmp     .next
.div:
    dec     r8d
    mov     ebx, dword [r9 + r8 * 4]
    dec     r8d
    mov     eax, dword [r9 + r8 * 4]
    cdq
    idiv    ebx
    mov     dword [r9 + r8 * 4], eax
    inc     r8d
    jmp     .next
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, dword [r9]
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
