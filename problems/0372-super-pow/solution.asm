; LeetCode 372. Super Pow
; int superPow(int a, int *b, int bSize)
; 逐位处理指数：res = pow(res,10) * pow(a,b[i]) mod 1337。
;
; System V AMD64 ABI: edi = a, rsi = b, edx = bSize, 返回值 eax

default rel

section .text
global superPow
superPow:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rsi
    mov     r13d, edx
    mov     eax, edi
    xor     edx, edx
    mov     ecx, 1337
    div     ecx
    mov     r14d, edx
    mov     ebx, 1
    xor     r15d, r15d
.loop:
    cmp     r15d, r13d
    jge     .done
    mov     edi, ebx
    mov     esi, 10
    call    powmod372
    mov     ebx, eax
    movsxd  rcx, r15d
    mov     esi, [r12 + rcx*4]
    mov     edi, r14d
    call    powmod372
    imul    eax, ebx
    xor     edx, edx
    mov     ecx, 1337
    div     ecx
    mov     ebx, edx
    inc     r15d
    jmp     .loop
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

powmod372:
    mov     r11d, 1
    mov     ecx, edi
    mov     r8d, esi
    mov     r10d, 1337
.pl:
    test    r8d, r8d
    jz      .pd
    test    r8d, 1
    jz      .skip
    mov     eax, r11d
    imul    eax, ecx
    xor     edx, edx
    div     r10d
    mov     r11d, edx
.skip:
    mov     eax, ecx
    imul    eax, ecx
    xor     edx, edx
    div     r10d
    mov     ecx, edx
    shr     r8d, 1
    jmp     .pl
.pd:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits