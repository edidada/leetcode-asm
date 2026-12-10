; LeetCode 1314. Matrix Block Sum
; int** matrixBlockSum(int** mat, int matSize, int* matColSize, int k,
;                      int* returnSize, int** returnColumnSizes)
;
; 二维前缀和，每个位置按 r±k、c±k 裁剪到边界后 O(1) 求矩形和。

extern malloc

section .bss
align 16
pre14: resd 131072

section .text
global matrixBlockSum
matrixBlockSum:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 72

    mov     rbx, rdi                  ; mat
    mov     r12d, esi                 ; rows
    mov     eax, [rdx]
    mov     [rsp], eax                ; cols
    mov     [rsp+8], ecx              ; k
    mov     [rsp+16], r8              ; returnSize
    mov     [rsp+24], r9              ; returnColumnSizes
    inc     eax
    mov     [rsp+32], eax             ; stride = cols+1

    ; 前缀和（(rows+1) x (cols+1)）
    lea     r14, [rel pre14]
    mov     ecx, [rsp+32]
    mov     eax, r12d
    inc     eax
    imul    eax, ecx
    mov     ecx, eax
    mov     rdi, r14
    xor     eax, eax
    rep stosd

    xor     r8d, r8d                  ; i
.px:
    cmp     r8d, r12d
    jge     .alloc
    mov     rax, [rbx + r8*8]
    xor     r9d, r9d
.pc:
    cmp     r9d, [rsp]
    jge     .pxn
    mov     ecx, [rax + r9*4]
    ; pre[i+1][j+1] = v + pre[i][j+1] + pre[i+1][j] - pre[i][j]
    mov     r10d, r8d
    inc     r10d
    imul    r10d, [rsp+32]
    add     r10d, r9d
    inc     r10d                      ; idx = (i+1)*stride + (j+1)
    mov     r11d, r10d
    sub     r11d, [rsp+32]
    movsxd  r11, r11d
    mov     edx, [r14 + r11*4]        ; pre[i][j+1]
    add     ecx, edx
    movsxd  r11, r10d
    mov     edx, [r14 + r11*4 - 4]    ; pre[i+1][j]
    add     ecx, edx
    mov     r11d, r10d
    sub     r11d, [rsp+32]
    dec     r11d
    movsxd  r11, r11d
    sub     ecx, [r14 + r11*4]        ; - pre[i][j]
    movsxd  r11, r10d
    mov     [r14 + r11*4], ecx
    inc     r9d
    jmp     .pc
.pxn:
    inc     r8d
    jmp     .px

.alloc:
    ; returnColumnSizes
    mov     edi, r12d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    mov     rdx, [rsp+24]
    mov     [rdx], rax
    xor     ecx, ecx
.frc:
    cmp     ecx, r12d
    jge     .mkres
    mov     edx, [rsp]
    mov     [r15 + rcx*4], edx
    inc     ecx
    jmp     .frc
.mkres:
    mov     edi, r12d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     [rsp+40], rax
    mov     rdx, [rsp+16]
    mov     [rdx], r12d

    xor     ebp, ebp                  ; i
.row:
    cmp     ebp, r12d
    jge     .done
    mov     edi, [rsp]
    shl     edi, 2
    call    malloc wrt ..plt
    mov     rdx, [rsp+40]
    mov     [rdx + rbp*8], rax

    ; r1 = max(0, i-k), r2 = min(rows-1, i+k)
    mov     r8d, ebp
    sub     r8d, [rsp+8]
    jns     .r1ok
    xor     r8d, r8d
.r1ok:
    mov     r9d, ebp
    add     r9d, [rsp+8]
    mov     ecx, r12d
    dec     ecx
    cmp     r9d, ecx
    jle     .r2ok
    mov     r9d, ecx
.r2ok:
    mov     [rsp+48], r8d
    mov     [rsp+52], r9d

    xor     ecx, ecx                  ; j
.col:
    cmp     ecx, [rsp]
    jge     .rown
    mov     r10d, ecx
    sub     r10d, [rsp+8]
    jns     .c1ok
    xor     r10d, r10d
.c1ok:
    mov     r11d, ecx
    add     r11d, [rsp+8]
    mov     edx, [rsp]
    dec     edx
    cmp     r11d, edx
    jle     .c2ok
    mov     r11d, edx
.c2ok:
    ; sum = pre[r2+1][c2+1] - pre[r1][c2+1] - pre[r2+1][c1] + pre[r1][c1]
    mov     edx, [rsp+52]
    inc     edx
    imul    edx, [rsp+32]
    add     edx, r11d
    inc     edx
    movsxd  rsi, edx
    mov     edi, [r14 + rsi*4]
    mov     edx, [rsp+48]
    imul    edx, [rsp+32]
    add     edx, r11d
    inc     edx
    movsxd  rsi, edx
    sub     edi, [r14 + rsi*4]
    mov     edx, [rsp+52]
    inc     edx
    imul    edx, [rsp+32]
    add     edx, r10d
    movsxd  rsi, edx
    sub     edi, [r14 + rsi*4]
    mov     edx, [rsp+48]
    imul    edx, [rsp+32]
    add     edx, r10d
    movsxd  rsi, edx
    add     edi, [r14 + rsi*4]
    mov     rdx, [rsp+40]
    mov     rsi, [rdx + rbp*8]
    mov     [rsi + rcx*4], edi
    inc     ecx
    jmp     .col
.rown:
    inc     ebp
    jmp     .row
.done:
    mov     rax, [rsp+40]
    add     rsp, 72
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits