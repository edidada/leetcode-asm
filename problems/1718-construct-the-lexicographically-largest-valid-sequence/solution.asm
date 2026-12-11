; LeetCode 1718. Construct the Lexicographically Largest Valid Sequence
; int* constructDistancedSequence(int n, int* returnSize)
;
; 回溯：位置从左到右填，数值从 n 往下试，得到的第一组解即字典序最大。

section .bss
res18:  resd 64
used18: resd 32
m18:    resd 1
len18:  resd 1

section .text
global constructDistancedSequence

; int bt18(int pos)
bt18:
    push    rbx
    push    r12
    mov     ebx, edi                 ; pos
    mov     eax, [rel len18]
    cmp     ebx, eax
    jge     .ok
    lea     rcx, [rel res18]
    movsxd  rdx, ebx
    cmp     dword [rcx + rdx*4], 0
    jne     .nextpos
    mov     r12d, [rel m18]          ; v = n
.try:
    cmp     r12d, 1
    jl      .fail
    lea     rcx, [rel used18]
    movsxd  rdx, r12d
    cmp     dword [rcx + rdx*4], 0
    jne     .nextv
    cmp     r12d, 1
    je      .one
    ; 间隔位 pos+v
    mov     eax, ebx
    add     eax, r12d
    cmp     eax, [rel len18]
    jge     .nextv
    lea     rcx, [rel res18]
    movsxd  rdx, eax
    cmp     dword [rcx + rdx*4], 0
    jne     .nextv
    ; 放置
    movsxd  rdx, ebx
    mov     [rcx + rdx*4], r12d
    movsxd  rdx, eax
    mov     [rcx + rdx*4], r12d
    lea     rcx, [rel used18]
    movsxd  rdx, r12d
    mov     dword [rcx + rdx*4], 1
    mov     edi, ebx
    call    bt18
    test    eax, eax
    jnz     .ok
    ; 撤销
    lea     rcx, [rel res18]
    movsxd  rdx, ebx
    mov     dword [rcx + rdx*4], 0
    mov     eax, ebx
    add     eax, r12d
    movsxd  rdx, eax
    mov     dword [rcx + rdx*4], 0
    lea     rcx, [rel used18]
    movsxd  rdx, r12d
    mov     dword [rcx + rdx*4], 0
    jmp     .nextv
.one:
    lea     rcx, [rel res18]
    movsxd  rdx, ebx
    mov     dword [rcx + rdx*4], 1
    lea     rcx, [rel used18]
    mov     dword [rcx + 4], 1
    mov     edi, ebx
    inc     edi
    call    bt18
    test    eax, eax
    jnz     .ok
    lea     rcx, [rel res18]
    movsxd  rdx, ebx
    mov     dword [rcx + rdx*4], 0
    lea     rcx, [rel used18]
    mov     dword [rcx + 4], 0
.nextv:
    dec     r12d
    jmp     .try
.nextpos:
    mov     edi, ebx
    inc     edi
    call    bt18
    jmp     .ret
.ok:
    mov     eax, 1
    jmp     .ret
.fail:
    xor     eax, eax
.ret:
    pop     r12
    pop     rbx
    ret

constructDistancedSequence:
    push    rbx
    push    r12
    mov     ebx, edi                 ; n
    mov     r12, rsi                 ; returnSize
    mov     [rel m18], ebx
    mov     eax, ebx
    add     eax, eax
    dec     eax
    mov     [rel len18], eax
    mov     [r12], eax
    ; 清空
    lea     rcx, [rel res18]
    xor     edx, edx
.z1:
    cmp     edx, 64
    jge     .z1d
    movsxd  rax, edx
    mov     dword [rcx + rax*4], 0
    inc     edx
    jmp     .z1
.z1d:
    lea     rcx, [rel used18]
    xor     edx, edx
.z2:
    cmp     edx, 32
    jge     .z2d
    movsxd  rax, edx
    mov     dword [rcx + rax*4], 0
    inc     edx
    jmp     .z2
.z2d:
    xor     edi, edi
    call    bt18
    lea     rax, [rel res18]
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
