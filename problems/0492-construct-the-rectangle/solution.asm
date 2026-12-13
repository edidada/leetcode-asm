; LeetCode 492. Construct the Rectangle
; int *constructRectangle(int area, int *returnSize)

default rel

extern malloc

section .text

global constructRectangle
constructRectangle:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     r12d, edi
    mov     r13, rsi
    mov     ebx, 1
.sqrt:
    lea     rax, [rbx + 1]
    imul    rax, rax
    movsxd  rdx, r12d
    cmp     rax, rdx
    jg      .chk
    inc     rbx
    jmp     .sqrt
.chk:
    mov     eax, r12d
    xor     edx, edx
    div     ebx
    test    edx, edx
    jz      .ok
    dec     rbx
    jmp     .chk
.ok:
    mov     edi, 8
    call    malloc wrt ..plt
    mov     r14, rax
    mov     eax, r12d
    xor     edx, edx
    div     ebx
    mov     [r14], eax
    mov     [r14 + 4], ebx
    mov     dword [r13], 2
    mov     rax, r14
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret