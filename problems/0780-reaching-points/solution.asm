; LeetCode 780. Reaching Points
; bool reachingPoints(int sx, int sy, int tx, int ty)
;
; 反向取模：不断把较大的坐标折回“最小且不小于起点”的值，一侧等于起点时检查另一侧差值能否整除。

section .text
global reachingPoints
reachingPoints:
.loop:
    cmp     rdx, rdi
    jl      .no
    cmp     rcx, rsi
    jl      .no
    cmp     rdx, rdi
    je      .txeq
    cmp     rcx, rsi
    je      .tyeq

    cmp     rdx, rcx
    je      .no
    jl      .suby
    mov     rax, rdx
    sub     rax, rdi
    xor     edx, edx
    div     rcx               ; rdx = 余数
    add     rdx, rdi          ; tx = sx + 余数
    jmp     .loop
.suby:
    mov     r9, rdx            ; 保存 tx（div 会覆盖 rdx）
    mov     rax, rcx
    sub     rax, rsi
    xor     edx, edx
    div     r9
    mov     rcx, rdx
    add     rcx, rsi          ; ty = sy + 余数
    mov     rdx, r9           ; 恢复 tx
    jmp     .loop

.txeq:
    mov     rax, rcx
    sub     rax, rsi
    mov     r8, rdi
    xor     edx, edx
    div     r8
    test    rdx, rdx
    jz      .yes
.no:
    xor     eax, eax
    ret
.tyeq:
    mov     rax, rdx
    sub     rax, rdi
    mov     r8, rsi
    xor     edx, edx
    div     r8
    test    rdx, rdx
    jz      .yes
    jmp     .no
.yes:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits