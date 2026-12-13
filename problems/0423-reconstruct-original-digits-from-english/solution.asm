; LeetCode 423. Reconstruct Original Digits from English
; char *originalDigits(char *s)
; 先统计字母频次，再利用数字英文单词里的唯一字母逐个反推。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .text
global originalDigits
originalDigits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    lea     r13, [rel cnt423]
    xor     ecx, ecx
.z:
    mov     dword [r13 + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .z
    xor     ebx, ebx
.c:
    movzx   eax, byte [r12 + rbx]
    test    al, al
    jz      .cd
    sub     eax, 97
    inc     dword [r13 + rax*4]
    inc     ebx
    jmp     .c
.cd:
    lea     r14, [rel dig423]
    mov     eax, [r13 + 25*4]
    mov     [r14], eax
    mov     eax, [r13 + 22*4]
    mov     [r14 + 8], eax
    mov     eax, [r13 + 20*4]
    mov     [r14 + 16], eax
    mov     eax, [r13 + 23*4]
    mov     [r14 + 24], eax
    mov     eax, [r13 + 6*4]
    mov     [r14 + 32], eax
    mov     eax, [r13 + 14*4]
    sub     eax, [r14]
    sub     eax, [r14 + 8]
    sub     eax, [r14 + 16]
    mov     [r14 + 4], eax
    mov     eax, [r13 + 7*4]
    sub     eax, [r14 + 32]
    mov     [r14 + 12], eax
    mov     eax, [r13 + 5*4]
    sub     eax, [r14 + 16]
    mov     [r14 + 20], eax
    mov     eax, [r13 + 18*4]
    sub     eax, [r14 + 24]
    mov     [r14 + 28], eax
    mov     eax, [r13 + 8*4]
    sub     eax, [r14 + 20]
    sub     eax, [r14 + 24]
    sub     eax, [r14 + 32]
    mov     [r14 + 36], eax
    lea     r15, [rel out423]
    xor     r12d, r12d
.d:
    cmp     r12d, 10
    jge     .dd
    mov     ecx, [r14 + r12*4]
    test    ecx, ecx
    jle     .dnext
    mov     dl, r12b
    add     dl, 48
.rep:
    mov     [r15], dl
    inc     r15
    dec     ecx
    jnz     .rep
.dnext:
    inc     r12d
    jmp     .d
.dd:
    mov     byte [r15], 0
    lea     rax, [rel out423]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
cnt423: resd 26
dig423: resd 10
out423: resb 256

section .note.GNU-stack noalloc noexec nowrite progbits