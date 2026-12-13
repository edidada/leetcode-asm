; LeetCode 464. Can I Win
; int canIWin(int maxChoosableInteger, int desiredTotal)
; 状压 DP + 记忆化：memo[mask] ∈ {-1 未知, 0 必败, 1 必胜}，每次调用前重置 1<<m 项。
default rel

section .bss
memo464:    resb 1048576

section .text
global canIWin

; rdi = mask, esi = remain, edx = m
dfs464:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     ebx, edi
    mov     r12d, esi
    mov     r13d, edx
    lea     rax, [memo464]
    movsx   eax, byte [rax + rbx]
    cmp     eax, -1
    jne     .ep
    xor     r14d, r14d
    xor     r15d, r15d
.loop:
    cmp     r15d, r13d
    jge     .store
    bt      ebx, r15d
    jc      .next
    lea     eax, [r15 + 1]
    cmp     eax, r12d
    jge     .win
    mov     edi, ebx
    mov     ecx, r15d
    mov     edx, 1
    shl     edx, cl
    or      edi, edx
    mov     esi, r12d
    lea     eax, [r15 + 1]
    sub     esi, eax
    mov     edx, r13d
    call    dfs464
    test    eax, eax
    jnz     .next
.win:
    mov     r14d, 1
    jmp     .store
.next:
    inc     r15d
    jmp     .loop
.store:
    lea     rax, [memo464]
    mov     [rax + rbx], r14b
    mov     eax, r14d
.ep:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

canIWin:
    cmp     esi, 0
    jle     .yes
    mov     eax, edi
    lea     ecx, [rdi + 1]
    imul    eax, ecx
    sar     eax, 1
    cmp     eax, esi
    jl      .no
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r14d, edi
    mov     r13d, esi
    mov     ecx, r14d
    mov     eax, 1
    shl     eax, cl
    mov     ecx, eax
    lea     rdi, [memo464]
    mov     al, 0xFF
    rep     stosb
    xor     edi, edi
    mov     esi, r13d
    mov     edx, r14d
    call    dfs464
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits