; LeetCode 3291. Minimum Number of Valid Strings to Form Target I
; int minValidStrings(char** words, int wordsSize, char* target)
;
default rel

section .bss
align 4
dpv:    resd 5005

section .text
global minValidStrings
minValidStrings:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    xor     eax, eax
.sl:
    cmp     byte [r14 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r15, rax
    lea     rbx, [rel dpv]
    mov     dword [rbx], 0
    mov     ecx, 1
.ini:
    cmp     ecx, r15d
    jg      .inid
    mov     dword [rbx + rcx*4], 0x3f3f3f3f
    inc     ecx
    jmp     .ini
.inid:
    xor     r8d, r8d
.il:
    cmp     r8, r15
    jge     .id
    mov     eax, [rbx + r8*4]
    cmp     eax, 0x3f3f3f3f
    je      .in
    xor     r9d, r9d
    xor     r10d, r10d
.wl:
    cmp     r10d, r13d
    jge     .wd
    movsxd  rax, r10d
    mov     rax, [r12 + rax*8]
    xor     ecx, ecx
.ml:
    movsxd  rdx, ecx
    movzx   edx, byte [rax + rdx]
    test    edx, edx
    jz      .md
    lea     r11, [r8 + rcx]
    cmp     r11, r15
    jge     .md
    cmp     dl, [r14 + r11]
    jne     .md
    inc     ecx
    jmp     .ml
.md:
    cmp     ecx, r9d
    jle     .wn
    mov     r9d, ecx
.wn:
    inc     r10d
    jmp     .wl
.wd:
    mov     eax, [rbx + r8*4]
    inc     eax
    mov     r11d, 1
.ul:
    cmp     r11d, r9d
    jg      .in
    lea     rdx, [r8 + r11]
    mov     ecx, [rbx + rdx*4]
    cmp     eax, ecx
    jge     .un
    mov     [rbx + rdx*4], eax
.un:
    inc     r11d
    jmp     .ul
.in:
    inc     r8
    jmp     .il
.id:
    mov     eax, [rbx + r15*4]
    cmp     eax, 0x3f3f3f3f
    jne     .fin
    mov     eax, -1
.fin:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
