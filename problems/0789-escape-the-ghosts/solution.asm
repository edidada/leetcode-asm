; LeetCode 789. Escape The Ghosts
; bool escapeGhosts(int** ghosts, int ghostsSize, int* ghostsColSize,
;                   int* target, int targetSize)
;
; 你在原点，到目标曼哈顿距离为 |tx|+|ty|；任何幽灵距离 <= 该值即被拦截。

section .text
global escapeGhosts
escapeGhosts:
    mov     r11d, esi          ; 幽灵数量
    mov     r8d, [rdx]
    mov     r9d, r8d
    sar     r9d, 31
    xor     r8d, r9d
    sub     r8d, r9d           ; |tx|
    mov     r10d, [rdx + 4]
    mov     r9d, r10d
    sar     r9d, 31
    xor     r10d, r9d
    sub     r10d, r9d          ; |ty|
    add     r8d, r10d          ; 我的距离 -> r8d

    xor     ecx, ecx
.loop:
    cmp     ecx, r11d
    jge     .yes
    movsxd  rax, ecx
    mov     rsi, [rdi + rax*8]
    mov     eax, [rsi]
    sub     eax, [rdx]
    mov     r9d, eax
    sar     r9d, 31
    xor     eax, r9d
    sub     eax, r9d
    mov     r10d, [rsi + 4]
    sub     r10d, [rdx + 4]
    mov     r9d, r10d
    sar     r9d, 31
    xor     r10d, r9d
    sub     r10d, r9d
    add     eax, r10d
    cmp     eax, r8d
    jle     .no
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits