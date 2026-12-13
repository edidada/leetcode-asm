; 839. Similar String Groups
; int numSimilarGroups(char **strs, int strsSize)
; 两串长度相同且错位不超过 2 个即为相似，用并查集合并后统计连通块数。
default rel
section .bss
align 32
p839: resd 302
section .text
global numSimilarGroups
numSimilarGroups:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     rdi, [rel p839]
    mov     ecx, r13d
.zi:
    mov     eax, ecx
    dec     eax
    mov     [rdi + rax*4], eax
    dec     ecx
    jnz     .zi
    xor     r8d, r8d
.il:
    cmp     r8d, r13d
    jge     .ild
    mov     r9d, r8d
    inc     r9d
.jl:
    cmp     r9d, r13d
    jge     .jld
    movsxd  rax, r8d
    mov     r10, [r12 + rax*8]
    movsxd  rcx, r9d
    mov     r11, [r12 + rcx*8]
    xor     ecx, ecx
.cm:
    mov     al, [r10 + rcx]
    cmp     al, [r11 + rcx]
    jne     .d1
.ck0:
    test    al, al
    jz      .sim
    inc     ecx
    jmp     .cm
.d1:
    inc     ecx
.d1l:
    mov     al, [r10 + rcx]
    cmp     al, [r11 + rcx]
    jne     .d2
    test    al, al
    jz      .next
    inc     ecx
    jmp     .d1l
.d2:
    inc     ecx
.d2l:
    mov     al, [r10 + rcx]
    cmp     al, [r11 + rcx]
    jne     .next
    test    al, al
    jz      .sim
    inc     ecx
    jmp     .d2l
.sim:
    movsxd  rax, r8d
    mov     ecx, [rdi + rax*4]
.fa:
    movsxd  rdx, ecx
    cmp     ecx, [rdi + rdx*4]
    je      .fad
    mov     ecx, [rdi + rdx*4]
    jmp     .fa
.fad:
    movsxd  rdx, r9d
    mov     esi, [rdi + rdx*4]
.fb:
    movsxd  rax, esi
    cmp     esi, [rdi + rax*4]
    je      .fbd
    mov     esi, [rdi + rax*4]
    jmp     .fb
.fbd:
    cmp     ecx, esi
    je      .next
    movsxd  rdx, r9d
    movsxd  rax, ecx
    mov     [rdi + rdx*4], eax
.next:
    inc     r9d
    jmp     .jl
.jld:
    inc     r8d
    jmp     .il
.ild:
    xor     r9d, r9d
    xor     ecx, ecx
.cnt:
    cmp     ecx, r13d
    jge     .cntd
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]
    cmp     eax, ecx
    jne     .cnn
    inc     r9d
.cnn:
    inc     ecx
    jmp     .cnt
.cntd:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits