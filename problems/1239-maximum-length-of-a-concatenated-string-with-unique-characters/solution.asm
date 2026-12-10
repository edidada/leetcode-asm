; LeetCode 1239. Maximum Length of a Concatenated String with Unique Characters
; int maxLength(char** arr, int arrSize)
;
; 每个字符串压成 26 位掩码（自身有重复字母则记为 0，不可用），
; 然后 DFS 枚举「选/不选」，选的时候要求与已有掩码无交集。

section .bss
align 16
w_mask: resd 64
w_len:  resd 64
n_all:  resd 1
best39: resd 1

section .text
global maxLength
maxLength:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                  ; arr
    mov     r12d, esi                 ; n
    mov     [rel n_all], esi
    mov     dword [rel best39], 0

    lea     r14, [rel w_mask]
    lea     r15, [rel w_len]
    xor     r13d, r13d
.pre:
    cmp     r13d, r12d
    jge     .go
    mov     rsi, [rbx + r13*8]        ; s
    xor     r8d, r8d                  ; mask
    xor     ecx, ecx                  ; len
.sl:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .sld
    sub     eax, 97
    bts     r8d, eax
    jc      .dup
    inc     ecx
    jmp     .sl
.dup:
    xor     r8d, r8d
.sld:
    mov     [r14 + r13*4], r8d
    mov     [r15 + r13*4], ecx
    inc     r13d
    jmp     .pre

.go:
    xor     edi, edi
    xor     esi, esi
    xor     edx, edx
    call    dfs
    mov     eax, [rel best39]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void dfs(int idx, int mask, int len)
dfs:
    push    rbx
    push    r12
    push    r13

    mov     ebx, edi
    mov     r12d, esi
    mov     r13d, edx

    cmp     ebx, [rel n_all]
    jge     .upd

    lea     edi, [rbx+1]
    mov     esi, r12d
    mov     edx, r13d
    call    dfs

    lea     rcx, [rel w_mask]
    mov     eax, [rcx + rbx*4]
    test    eax, eax
    jz      .done
    test    r12d, eax
    jnz     .done
    or      r12d, eax
    lea     rcx, [rel w_len]
    add     r13d, [rcx + rbx*4]
    lea     edi, [rbx+1]
    mov     esi, r12d
    mov     edx, r13d
    call    dfs
    jmp     .done
.upd:
    mov     eax, r13d
    cmp     eax, [rel best39]
    jle     .done
    mov     [rel best39], eax
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits