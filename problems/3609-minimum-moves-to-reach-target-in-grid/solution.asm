; LeetCode 3609. Minimum Moves to Reach Target in Grid
; int minMoves(int sx, int sy, int tx, int ty)
; 正向移动：记 m = max(x, y)，可移动到 (x+m, y) 或 (x, y+m)。
; 反向从 (tx, ty) 往 (sx, sy) 推：
;   - tx > ty 时，最后一步一定增加的是 x。
;       * tx < 2*ty：只能减去 ty；
;       * tx >= 2*ty：只能是 x 翻倍，要求 tx 为偶数，tx /= 2。
;   - ty > tx 对称。
;   - tx == ty 且不是起点：只能由 (0, ty) 或 (tx, 0) 得到。
; 反向每步唯一，因此步数即最少步数；无法回退则返回 -1。
;
; System V AMD64 ABI: edi = sx, esi = sy, edx = tx, ecx = ty

default rel

section .text
global minMoves
minMoves:
    mov     r8d, edx                ; tx
    mov     r9d, ecx                ; ty
    mov     r10d, edi               ; sx
    mov     r11d, esi               ; sy
    xor     eax, eax                ; moves

.loop:
    cmp     r8d, r10d
    jne     .cont
    cmp     r9d, r11d
    jne     .cont
    ret

.cont:
    cmp     r8d, r10d
    jl      .fail
    cmp     r9d, r11d
    jl      .fail

    cmp     r8d, r9d
    jg      .x_big
    jl      .y_big

    ; tx == ty
    test    r10d, r10d
    jnz     .eq_sy
    xor     r8d, r8d                ; (0, ty)
    jmp     .inc
.eq_sy:
    test    r11d, r11d
    jnz     .fail
    xor     r9d, r9d                ; (tx, 0)
    jmp     .inc

.x_big:
    mov     edx, r9d
    add     edx, edx
    cmp     r8d, edx
    jl      .x_sub
    test    r8d, 1
    jnz     .fail
    shr     r8d, 1
    jmp     .inc
.x_sub:
    sub     r8d, r9d
    jmp     .inc

.y_big:
    mov     edx, r8d
    add     edx, edx
    cmp     r9d, edx
    jl      .y_sub
    test    r9d, 1
    jnz     .fail
    shr     r9d, 1
    jmp     .inc
.y_sub:
    sub     r9d, r8d

.inc:
    inc     eax
    jmp     .loop

.fail:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
