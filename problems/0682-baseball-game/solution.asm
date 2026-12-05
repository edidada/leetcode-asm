; LeetCode 682. Baseball Game
; int calPoints(char **operations, int operationsSize)
; 用数组模拟栈，同时维护总分。
;
; System V AMD64 ABI: rdi = operations, esi = operationsSize, 返回值 eax

default rel

section .bss
align 4
baseball_stack:
    resd 1000

section .text
global calPoints
calPoints:
    push    rbx
    push    r12
    lea     r8, [rel baseball_stack]
    xor     eax, eax                ; score sum
    xor     r9d, r9d                ; stack top
    xor     ecx, ecx                ; operation index

.loop:
    cmp     ecx, esi
    jge     .done
    mov     rdx, qword [rdi + rcx*8]
    mov     r10b, byte [rdx]

    cmp     r10b, '+'
    je      .plus
    cmp     r10b, 'D'
    je      .double
    cmp     r10b, 'C'
    je      .cancel

    xor     r12d, r12d              ; parsed value
    mov     ebx, 1                  ; sign
    cmp     byte [rdx], '-'
    jne     .digits
    mov     ebx, -1
    inc     rdx

.digits:
    movzx   r10d, byte [rdx]
    test    r10b, r10b
    jz      .parsed
    sub     r10d, '0'
    imul    r12d, r12d, 10
    add     r12d, r10d
    inc     rdx
    jmp     .digits

.parsed:
    imul    r12d, ebx
    mov     dword [r8 + r9*4], r12d
    add     eax, r12d
    inc     r9d
    jmp     .next

.plus:
    mov     r10d, dword [r8 + r9*4 - 8]
    add     r10d, dword [r8 + r9*4 - 4]
    mov     dword [r8 + r9*4], r10d
    add     eax, r10d
    inc     r9d
    jmp     .next

.double:
    mov     r10d, dword [r8 + r9*4 - 4]
    add     r10d, r10d
    mov     dword [r8 + r9*4], r10d
    add     eax, r10d
    inc     r9d
    jmp     .next

.cancel:
    dec     r9d
    sub     eax, dword [r8 + r9*4]

.next:
    inc     ecx
    jmp     .loop

.done:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
