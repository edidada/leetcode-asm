; LeetCode 3751. Total Waviness of Numbers in Range I
; int totalWaviness(int num1, int num2)
;
default rel

section .bss
wg:     resb 32

section .text
global totalWaviness
totalWaviness:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12d, edi
    mov     r13d, esi
    xor     ebx, ebx
.num:
    cmp     r12d, r13d
    jg      .numd
    lea     rsi, [rel wg]
    mov     eax, r12d
    mov     r8d, 10
    xor     ecx, ecx
.dv:
    xor     edx, edx
    div     r8d
    mov     [rsi + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .dv
    cmp     ecx, 3
    jl      .nn
    mov     edx, 1
.dg:
    mov     eax, ecx
    dec     eax
    cmp     edx, eax
    jge     .nn
    movsxd  rax, edx
    movzx   r9d, byte [rsi + rax]
    mov     eax, edx
    dec     eax
    movsxd  rax, eax
    movzx   r10d, byte [rsi + rax]
    lea     eax, [edx + 1]
    movsxd  rax, eax
    movzx   r11d, byte [rsi + rax]
    cmp     r9d, r10d
    jle     .va
    cmp     r9d, r11d
    jle     .va
    inc     ebx
    jmp     .nn2
.va:
    cmp     r9d, r10d
    jge     .nn2
    cmp     r9d, r11d
    jge     .nn2
    inc     ebx
.nn2:
    inc     edx
    jmp     .dg
.nn:
    inc     r12d
    jmp     .num
.numd:
    mov     eax, ebx
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
