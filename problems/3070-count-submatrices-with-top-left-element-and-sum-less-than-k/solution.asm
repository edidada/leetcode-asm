; LeetCode 3070. Count Submatrices with Top-Left Element and Sum Less Than k
; int countSubmatrices(int** grid, int gridSize, int* gridColSize, int k)
;
default rel

section .bss
alignb 8
pf9:    resq 16900

section .text
global countSubmatrices
countSubmatrices:
    push    rbx
    push    r12
    push    r13
    movsxd  r12, ecx
    mov     r8d, [rdx]
    lea     r9, [rel pf9]
    xor     ecx, ecx
.z:
    cmp     ecx, 16900
    jge     .zd
    mov     qword [r9 + rcx*8], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r10d, r10d
    xor     r13d, r13d
.ol:
    cmp     r10d, esi
    jge     .old
    movsxd  rax, r10d
    mov     r11, [rdi + rax*8]
    xor     ebx, ebx
.il:
    cmp     ebx, r8d
    jge     .ild
    mov     rdx, r10
    inc     rdx
    imul    rdx, 130
    lea     rdx, [rdx + rbx + 1]
    movsxd  rcx, dword [r11 + rbx*4]
    mov     rax, [r9 + rdx*8]
    add     rax, rcx
    add     rax, [r9 + rdx*8 - 1040]
    add     rax, [r9 + rdx*8 - 8]
    sub     rax, [r9 + rdx*8 - 1048]
    mov     [r9 + rdx*8], rax
    cmp     rax, r12
    jg      .nx
    inc     r13d
.nx:
    inc     ebx
    jmp     .il
.ild:
    inc     r10d
    jmp     .ol
.old:
    mov     eax, r13d
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
