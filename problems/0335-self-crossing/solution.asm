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
    mov     r9d, [rdi + r8*4]        ; d[i]
    mov     r10d, [rdi + r8*4 - 8]   ; d[i-2]
    cmp     r9d, r10d
    jl      .c2
    mov     r11d, [rdi + r8*4 - 4]   ; d[i-1]
    mov     edx, [rdi + r8*4 - 12]   ; d[i-3]
    cmp     r11d, edx
    jg      .c2
    mov     eax, 1
    jmp     .ret
.c2:
    cmp     ecx, 4
    jl      .c3
    mov     r11d, [rdi + r8*4 - 4]
    mov     edx, [rdi + r8*4 - 12]
    cmp     r11d, edx
    jne     .c3
    mov     r9d, [rdi + r8*4]
    movsxd  rax, ecx
    mov     r10d, [rdi + rax*4 - 16]
    add     r9d, r10d
    mov     r10d, [rdi + rax*4 - 8]
    cmp     r9d, r10d
    jl      .c3
    mov     eax, 1
    jmp     .ret
.c3:
    cmp     ecx, 5
    jl      .next
    movsxd  rax, ecx
    mov     r9d, [rdi + rax*4 - 8]
    mov     r10d, [rdi + rax*4 - 16]
    cmp     r9d, r10d
    jl      .next
    mov     r9d, [rdi + rax*4 - 12]
    mov     r10d, [rdi + rax*4 - 4]
    cmp     r9d, r10d
    jl      .next
    mov     r9d, [rdi + rax*4]
    add     r9d, [rdi + rax*4 - 16]
    cmp     r9d, [rdi + rax*4 - 8]
    jl      .next
    mov     r9d, [rdi + rax*4 - 4]
    add     r9d, [rdi + rax*4 - 20]
    cmp     r9d, [rdi + rax*4 - 12]
    jl      .next
    mov     eax, 1
    jmp     .ret
.next:
    inc     ecx
    jmp     .loop
.ret:
    ret