; LeetCode 2087. Minimum Cost Homecoming of a Robot in a Grid
; int minCost(int *startPos, int startPosSize, int *homePos, int homePosSize,
;             int *rowCosts, int rowCostsSize, int *colCosts, int colCostsSize)
; 所有单调路径经过的行、列相同。向下/右走时经过 [start+1, home]，
; 向上/左走时经过 [home, start-1]；行、列分别累加即可。
;
; System V AMD64 ABI:
;   rdi = startPos, rsi = startPosSize, rdx = homePos, rcx = homePosSize
;   r8 = rowCosts, r9 = rowCostsSize
;   [rsp+8] = colCosts, [rsp+16] = colCostsSize

default rel

section .text
global minCost
minCost:
    mov     r10d, dword [rdi]       ; start row
    mov     r11d, dword [rdi + 4]   ; start col
    mov     eax, dword [rdx]        ; home row
    mov     ecx, dword [rdx + 4]    ; home col
    mov     rdi, qword [rsp + 8]    ; colCosts

    xor     esi, esi                ; total cost

    ; ---- 行 ----
    cmp     r10d, eax
    je      .rows_done
    jl      .rows_down
    ; start > home: [home, start-1]
    mov     edx, eax
    lea     r9d, [r10 - 1]
    jmp     .row_loop
.rows_down:
    ; start < home: [start+1, home]
    lea     edx, [r10 + 1]
    mov     r9d, eax
.row_loop:
    cmp     edx, r9d
    jg      .rows_done
    add     esi, dword [r8 + rdx*4]
    inc     edx
    jmp     .row_loop
.rows_done:

    ; ---- 列 ----
    cmp     r11d, ecx
    je      .done
    jl      .cols_right
    ; start > home: [home, start-1]
    mov     edx, ecx
    lea     r9d, [r11 - 1]
    jmp     .col_loop
.cols_right:
    ; start < home: [start+1, home]
    lea     edx, [r11 + 1]
    mov     r9d, ecx
.col_loop:
    cmp     edx, r9d
    jg      .done
    add     esi, dword [rdi + rdx*4]
    inc     edx
    jmp     .col_loop

.done:
    mov     eax, esi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
