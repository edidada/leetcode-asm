; LeetCode 1449. Form Largest Integer With Digits That Add up to Target
; char* largestNumber(int* cost, int costSize, int target)
;
; 完全背包求"位数最多"，再按位贪心取最大数字。

section .bss
dp49:  resd 5005
buf49: resb 5006

section .rodata
zero49: db "0", 0

section .text

section .text
global largestNumber
largestNumber:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; cost
    mov     r12d, esi                ; costSize
    mov     r13d, edx                ; target
    lea     r14, [rel dp49]

    xor     ecx, ecx
.zi:
    cmp     ecx, r13d
    jg      .zid
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], -1
    inc     ecx
    jmp     .zi
.zid:
    mov     dword [r14], 0
    mov     r15d, 1                  ; t
.tl:
    cmp     r15d, r13d
    jg      .tld
    xor     r8d, r8d                 ; digit index
.dl:
    cmp     r8d, r12d
    jge     .dn2
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]       ; c
    cmp     r15d, edx
    jl      .dnx
    mov     eax, r15d
    sub     eax, edx
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    test    eax, eax
    js      .dnx
    inc     eax
    movsxd  rdx, r15d
    cmp     eax, [r14 + rdx*4]
    jle     .dnx
    mov     [r14 + rdx*4], eax
.dnx:
    inc     r8d
    jmp     .dl
.dn2:
    inc     r15d
    jmp     .tl
.tld:
    movsxd  rax, r13d
    mov     r9d, [r14 + rax*4]
    test    r9d, r9d
    js      .neg
    lea     r10, [rel buf49]
    xor     r11d, r11d               ; pos
    mov     r15d, r13d               ; 剩余
.pl:
    cmp     r11d, r9d
    jge     .pld
    mov     r8d, r12d
    dec     r8d
.pk:
    test    r8d, r8d
    js      .pld
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    cmp     r15d, edx
    jl      .pkn
    mov     eax, r15d
    sub     eax, edx
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    mov     edi, r15d
    movsxd  rdi, edi
    mov     edi, [r14 + rdi*4]
    dec     edi
    cmp     eax, edi
    jne     .pkn
    lea     eax, [r8d + '1']
    movsxd  rdi, r11d
    mov     [r10 + rdi], al
    inc     r11d
    sub     r15d, edx
    jmp     .pl
.pkn:
    dec     r8d
    jmp     .pk
.pld:
    movsxd  rax, r11d
    mov     byte [r10 + rax], 0
    mov     rax, r10
    jmp     .ret
.neg:
    lea     rax, [rel zero49]
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
