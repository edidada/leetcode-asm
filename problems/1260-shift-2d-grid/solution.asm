; LeetCode 1260. Shift 2D Grid
; int** shiftGrid(int** grid, int gridSize, int* gridColSize, int k,
;                 int* returnSize, int** returnColumnSizes)
;
; 整体右移 k 位等价于把二维网格拉平成一维后循环右移 k 位（行尾元素绕到下一行行首）。

extern malloc

section .text
global shiftGrid
shiftGrid:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     rbx, rdi                  ; grid
    mov     r12d, esi                 ; rows
    mov     r13d, [rdx]               ; cols
    mov     eax, r12d
    imul    eax, r13d
    mov     [rsp+8], eax              ; P = rows*cols
    mov     eax, ecx                  ; k
    xor     edx, edx
    div     dword [rsp+8]
    mov     r14d, edx                 ; k % P
    mov     [rsp+32], r8              ; returnSize
    mov     [rsp+40], r9              ; returnColumnSizes

    mov     edi, r12d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     [rsp+24], rax
    mov     rdx, [rsp+40]
    mov     [rdx], rax
    xor     edx, edx
.frcs:
    cmp     edx, r12d
    jge     .mkres
    mov     [rax + rdx*4], r13d
    inc     edx
    jmp     .frcs

.mkres:
    mov     edi, r12d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     r15, rax
    mov     rdx, [rsp+32]
    mov     [rdx], r12d

    xor     ebp, ebp
.row:
    cmp     ebp, r12d
    jge     .done
    mov     edi, r13d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     [r15 + rbp*8], rax

    mov     r11d, ebp
    imul    r11d, r13d                ; base = r*cols
    xor     r10d, r10d
.col:
    cmp     r10d, r13d
    jge     .rown
    mov     eax, r11d
    add     eax, r10d
    sub     eax, r14d
    jns     .pos
    add     eax, [rsp+8]
.pos:
    xor     edx, edx
    div     r13d                      ; eax=行, edx=列
    mov     rsi, [rbx + rax*8]
    mov     ecx, [rsi + rdx*4]
    mov     rsi, [r15 + rbp*8]
    mov     [rsi + r10*4], ecx
    inc     r10d
    jmp     .col
.rown:
    inc     ebp
    jmp     .row

.done:
    mov     rax, r15
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits