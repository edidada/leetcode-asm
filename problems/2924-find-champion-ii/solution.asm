; LeetCode 2924. Find Champion II
; int findChampion(int n, int** edges, int edgesSize, int* edgesColSize)
;
default rel

section .bss
align 4
ind9e:  resd 128

section .text
global findChampion
findChampion:
    push    rbx
    lea     r8, [rel ind9e]
    xor     ecx, ecx
.z:
    cmp     ecx, 128
    jge     .zd
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r9d, r9d
.l:
    cmp     r9d, edx
    jge     .ld
    movsxd  rax, r9d
    mov     r10, [rsi + rax*8]
    movsxd  r11, dword [r10 + 4]
    inc     dword [r8 + r11*4]
    inc     r9d
    jmp     .l
.ld:
    xor     eax, eax
    mov     ebx, -1
    xor     ecx, ecx
.c:
    cmp     ecx, edi
    jge     .cd
    movsxd  rdx, ecx
    cmp     dword [r8 + rdx*4], 0
    jne     .cn
    inc     eax
    mov     ebx, ecx
.cn:
    inc     ecx
    jmp     .c
.cd:
    cmp     eax, 1
    jne     .nf
    mov     eax, ebx
    pop     rbx
    ret
.nf:
    mov     eax, -1
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
