; 335. Self Crossing
default rel
section .text
global isSelfCrossing
isSelfCrossing:
    xor     eax, eax
    cmp     esi, 4
    jl      .ret
    mov     ecx, 3
.loop:
    cmp     ecx, esi
    jge     .ret
    movsxd  r8, ecx
    mov     r9d, [rdi + r8*4]
    mov     r10d, [rdi + r8*4 - 8]
    cmp     r9d, r10d
    jl      .c2
    mov     r11d, [rdi + r8*4 - 4]
    cmp     r11d, [rdi + r8*4 - 12]
    jg      .c2
    mov     eax, 1
    jmp     .ret
.c2:
    cmp     ecx, 4
    jl      .c3
    mov     r11d, [rdi + r8*4 - 4]
    cmp     r11d, [rdi + r8*4 - 12]
    jne     .c3
    mov     edx, [rdi + r8*4]
    add     edx, [rdi + r8*4 - 16]
    cmp     edx, [rdi + r8*4 - 8]
    jl      .c3
    mov     eax, 1
    jmp     .ret
.c3:
    cmp     ecx, 5
    jl      .next
    mov     edx, [rdi + r8*4 - 8]
    cmp     edx, [rdi + r8*4 - 16]
    jl      .next
    mov     edx, [rdi + r8*4 - 12]
    cmp     edx, [rdi + r8*4 - 4]
    jl      .next
    mov     edx, [rdi + r8*4]
    add     edx, [rdi + r8*4 - 16]
    cmp     edx, [rdi + r8*4 - 8]
    jl      .next
    mov     edx, [rdi + r8*4 - 4]
    add     edx, [rdi + r8*4 - 20]
    cmp     edx, [rdi + r8*4 - 12]
    jl      .next
    mov     eax, 1
    jmp     .ret
.next:
    inc     ecx
    jmp     .loop
.ret:
    ret