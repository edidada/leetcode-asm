; LeetCode 2937. Make Three Strings Equal
; int findMinimumOperations(char* s1, char* s2, char* s3)
;
default rel

section .text
global findMinimumOperations
findMinimumOperations:
    xor     r8d, r8d
.cp:
    movsxd  r8, r8d
    mov     al, [rdi + r8]
    test    al, al
    jz      .cpd
    cmp     al, [rsi + r8]
    jne     .cpd
    cmp     al, [rdx + r8]
    jne     .cpd
    inc     r8d
    jmp     .cp
.cpd:
    test    r8d, r8d
    jnz     .ok
    mov     eax, -1
    ret
.ok:
    xor     eax, eax
    xor     ecx, ecx
.l1:
    movsxd  r9, ecx
    cmp     byte [rdi + r9], 0
    je      .l1d
    inc     ecx
    jmp     .l1
.l1d:
    add     eax, ecx
    xor     ecx, ecx
.l2:
    movsxd  r9, ecx
    cmp     byte [rsi + r9], 0
    je      .l2d
    inc     ecx
    jmp     .l2
.l2d:
    add     eax, ecx
    xor     ecx, ecx
.l3:
    movsxd  r9, ecx
    cmp     byte [rdx + r9], 0
    je      .l3d
    inc     ecx
    jmp     .l3
.l3d:
    add     eax, ecx
    mov     ecx, r8d
    lea     ecx, [rcx + rcx*2]
    sub     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
