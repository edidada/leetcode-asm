; LeetCode 474. Ones and Zeroes
; int findMaxForm(char **strs, int strsSize, int m, int n)

default rel

section .bss
align 4
dp474: resd 10201

section .text

global findMaxForm
findMaxForm:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15d, ecx

    lea     rbp, [rel dp474]
    mov     ecx, r15d
    inc     ecx                  ; stride = n + 1
    mov     eax, r14d
    inc     eax
    imul    eax, ecx
    xor     edx, edx
.zero:
    cmp     edx, eax
    jge     .zd
    mov     dword [rbp + rdx*4], 0
    inc     edx
    jmp     .zero
.zd:
    xor     ebx, ebx
.str:
    cmp     ebx, r13d
    jge     .ret
    mov     rdx, [r12 + rbx*8]
    xor     r8d, r8d             ; zeros
    xor     r9d, r9d             ; ones
.cs:
    movsx   eax, byte [rdx]
    test    eax, eax
    jz      .csd
    cmp     al, '0'
    jne     .cs1
    inc     r8d
    jmp     .csn
.cs1:
    inc     r9d
.csn:
    inc     rdx
    jmp     .cs
.csd:
    mov     ecx, r15d
    inc     ecx
    mov     r10d, r14d
.i:
    cmp     r10d, r8d
    jl      .nstr
    mov     r11d, r15d
.j:
    cmp     r11d, r9d
    jl      .ni
    mov     eax, r10d
    imul    eax, ecx
    add     eax, r11d
    mov     edx, r10d
    sub     edx, r8d
    imul    edx, ecx
    mov     esi, r11d
    sub     esi, r9d
    add     edx, esi
    mov     edi, [rbp + rdx*4]
    inc     edi
    cmp     edi, [rbp + rax*4]
    jle     .jdec
    mov     [rbp + rax*4], edi
.jdec:
    dec     r11d
    jmp     .j
.ni:
    dec     r10d
    jmp     .i
.nstr:
    inc     ebx
    jmp     .str
.ret:
    mov     eax, r14d
    mov     ecx, r15d
    inc     ecx
    imul    eax, ecx
    add     eax, r15d
    mov     eax, [rbp + rax*4]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret