; LeetCode 526. Beautiful Arrangement
; int countArrangement(int n)
; 回溯：位置 i 上放能整除 i 或被 i 整除的未用数字。

default rel

section .bss
align 4
n526: resd 1
cnt526: resd 1

section .text

dfs526:
    ; edi = 位置, esi = 已用位掩码
    cmp     edi, [rel n526]
    jg      .full
    mov     ecx, 1
.loop:
    cmp     ecx, [rel n526]
    jg      .back
    mov     eax, 1
    mov     edx, ecx
    mov     r8d, edx
    ; 检查位
    bt      esi, ecx
    jc      .nxt
    ; v % i == 0 或 i % v == 0
    mov     eax, ecx
    xor     edx, edx
    div     edi
    test    edx, edx
    jz      .place
    mov     eax, edi
    xor     edx, edx
    mov     r9d, ecx
    div     r9d
    test    edx, edx
    jnz     .nxt
.place:
    mov     eax, 1
    mov     edx, ecx
    ; mask | (1<<v)
    mov     eax, 1
    shl     eax, cl
    mov     edx, esi
    or      edx, eax
    push    rcx
    push    rsi
    push    rdi
    mov     esi, edx
    lea     eax, [rdi + 1]
    mov     edi, eax
    call    dfs526
    pop     rdi
    pop     rsi
    pop     rcx
.nxt:
    inc     ecx
    jmp     .loop
.back:
    ret
.full:
    inc     dword [rel cnt526]
    ret

global countArrangement
countArrangement:
    push    rbx
    mov     [rel n526], edi
    mov     dword [rel cnt526], 0
    mov     edi, 1
    xor     esi, esi
    call    dfs526
    mov     eax, [rel cnt526]
    pop     rbx
    ret