; LeetCode 3750. Minimum Flips to Make Binary String Equal to Reverse
; int minimumFlips(int n)
;
default rel

section .bss
bb0:    resb 64

section .text
global minimumFlips
minimumFlips:
    push    rbx
    lea     rsi, [rel bb0]
    mov     eax, edi
    xor     ecx, ecx
.dv:
    mov     edx, eax
    and     edx, 1
    add     edx, 48
    mov     [rsi + rcx], dl
    shr     eax, 1
    inc     ecx
    test    eax, eax
    jnz     .dv
    xor     ebx, ebx
    xor     edx, edx
.l:
    cmp     edx, ecx
    jge     .d
    mov     eax, ecx
    dec     eax
    sub     eax, edx
    movsxd  rax, eax
    movsxd  r8, edx
    mov     r9b, [rsi + rax]
    cmp     r9b, [rsi + r8]
    je      .n
    inc     ebx
.n:
    inc     edx
    jmp     .l
.d:
    mov     eax, ebx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
