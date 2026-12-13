; 396. Rotate Function
default rel
section .text
global maxRotateFunction
maxRotateFunction:
    test    esi, esi
    jz      .zero
    xor     eax, eax                ; sum
    xor     edx, edx                ; f0
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .ld
    movsxd  r8, ecx
    mov     r9d, [rdi + r8*4]
    add     eax, r9d
    imul    r9d, ecx
    add     edx, r9d
    inc     ecx
    jmp     .loop
.ld:
    mov     r10d, edx               ; best
    mov     ecx, 1
.calc:
    cmp     ecx, esi
    jge     .fin
    mov     r8d, esi
    sub     r8d, ecx
    movsxd  r8, r8d
    mov     r9d, [rdi + r8*4]
    imul    r9d, esi
    sub     edx, r9d
    add     edx, eax
    cmp     edx, r10d
    jle     .next
    mov     r10d, edx
.next:
    inc     ecx
    jmp     .calc
.fin:
    mov     eax, r10d
    ret
.zero:
    xor     eax, eax
    ret