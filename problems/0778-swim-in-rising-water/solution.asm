; LeetCode 778. Swim in Rising Water
; int swimInWater(int **grid, int gridSize, int *gridColSize)
;
; 二分答案 t：BFS 判断只走高度 <= t 的格子能否从 (0,0) 到 (n-1,n-1)。

default rel
%define MAXC 2500

section .bss
align 4
g_vis:  resb MAXC
g_q:    resd MAXC
g_head: resd 1
g_tail: resd 1
g_k:    resd 1
g_t:    resd 1
g_idx:  resd 1
g_row:  resd 1
g_col:  resd 1
g_mid:  resd 1

section .text
global swimInWater
swimInWater:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]
    mov     eax, r12d
    imul    eax, r13d
    mov     r14d, eax

    xor     r15d, r15d
    mov     ebp, r14d
    dec     ebp
.bs:
    cmp     r15d, ebp
    jge     .done
    lea     eax, [r15d + ebp]
    shr     eax, 1
    mov     [rel g_mid], eax
    mov     edi, eax
    call    reach
    mov     ecx, [rel g_mid]
    test    eax, eax
    jz      .raise
    mov     ebp, ecx
    jmp     .bs
.raise:
    lea     r15d, [rcx + 1]
    jmp     .bs
.done:
    mov     eax, r15d

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; reach(edi = t) -> eax；使用 rbx/r12d/r13d/r14d
reach:
    push    r15
    mov     [rel g_t], edi
    lea     rdi, [rel g_vis]
    xor     eax, eax
    mov     ecx, r14d
    rep     stosb

    mov     rsi, [rbx]
    mov     eax, [rsi]
    cmp     eax, [rel g_t]
    jg      .fail
    mov     byte [rel g_vis], 1
    lea     rsi, [rel g_q]
    mov     dword [rsi], 0
    mov     dword [rel g_head], 0
    mov     dword [rel g_tail], 1

.rl:
    mov     eax, [rel g_head]
    cmp     eax, [rel g_tail]
    jge     .fail
    lea     rsi, [rel g_q]
    movsxd  rcx, eax
    mov     eax, [rsi + rcx*4]
    inc     dword [rel g_head]
    mov     ecx, r14d
    dec     ecx
    cmp     eax, ecx
    je      .ok

    mov     [rel g_idx], eax
    xor     edx, edx
    div     r13d
    mov     [rel g_row], eax
    mov     [rel g_col], edx
    mov     dword [rel g_k], 0

.kl:
    mov     ecx, [rel g_k]
    cmp     ecx, 4
    jge     .rl
    mov     eax, [rel g_idx]
    mov     edx, [rel g_row]
    mov     r10d, [rel g_col]
    cmp     ecx, 0
    je      .up
    cmp     ecx, 1
    je      .down
    cmp     ecx, 2
    je      .left
    lea     r11d, [r10d + 1]
    cmp     r11d, r13d
    jge     .knext
    lea     r11d, [eax + 1]
    jmp     .have
.up:
    test    edx, edx
    jz      .knext
    mov     r11d, eax
    sub     r11d, r13d
    jmp     .have
.down:
    lea     r15d, [edx + 1]
    cmp     r15d, r12d
    jge     .knext
    mov     r11d, eax
    add     r11d, r13d
    jmp     .have
.left:
    test    r10d, r10d
    jz      .knext
    lea     r11d, [eax - 1]

.have:
    lea     rdi, [rel g_vis]
    movsxd  rcx, r11d
    cmp     byte [rdi + rcx], 0
    jne     .knext
    mov     eax, r11d
    xor     edx, edx
    div     r13d
    movsxd  rax, eax
    mov     rsi, [rbx + rax*8]
    movsxd  rdx, edx
    mov     eax, [rsi + rdx*4]
    cmp     eax, [rel g_t]
    jg      .knext
    mov     byte [rdi + rcx], 1
    lea     rsi, [rel g_q]
    mov     ecx, [rel g_tail]
    movsxd  rcx, ecx
    mov     [rsi + rcx*4], r11d
    inc     dword [rel g_tail]
.knext:
    inc     dword [rel g_k]
    jmp     .kl
.ok:
    mov     eax, 1
    pop     r15
    ret
.fail:
    xor     eax, eax
    pop     r15
    ret

section .note.GNU-stack noalloc noexec nowrite progbits