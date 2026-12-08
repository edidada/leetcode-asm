; LeetCode 3603. Minimum Cost Path with Alternating Directions II
; long long minCost(int m, int n, int **waitCost, int waitCostSize, int *waitCostColSize)
; 进入格子 (i,j) 的花费为 (i+1)*(j+1)；每一步在奇数秒向右/下移动，
; 偶数秒原地等待并支付 waitCost。起点 (0,0) 进入后立刻可以移动，
; 因此起点的等待花费记为 0（只有在起点“停留后再走”才支付）。
;
; dp[i][j] = 到达 (i,j) 的最小总花费
; dp[0][0] = 1
; dp[i][j] = entry + min(dp[i-1][j] + wait'(i-1,j), dp[i][j-1] + wait'(i,j-1))
; 其中 wait'(0,0) = 0，其余等于 waitCost。
;
; System V AMD64 ABI: rdi = m, esi = n, rdx = waitCost,
;                     ecx = waitCostSize, r8 = waitCostColSize

default rel

section .bss
align 8
dp:     resq 100005

section .text
global minCost
minCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     r12d, edi               ; m
    mov     r13d, esi               ; n
    mov     rbx, rdx                ; waitCost
    lea     r9, [rel dp]

    mov     eax, r12d
    imul    eax, r13d
    mov     r15d, eax               ; total

    xor     r10d, r10d              ; i
.row:
    cmp     r10d, r12d
    jge     .fin
    xor     r11d, r11d              ; j
.col:
    cmp     r11d, r13d
    jge     .next_row

    ; k = i * n + j
    mov     eax, r10d
    imul    eax, r13d
    add     eax, r11d
    movsxd  rax, eax
    mov     [rsp], rax

    ; entry = (i+1) * (j+1)
    mov     eax, r10d
    inc     eax
    mov     ecx, r11d
    inc     ecx
    imul    eax, ecx
    movsxd  rax, eax
    mov     [rsp + 8], rax

    ; 起点
    test    r10d, r10d
    jnz     .not_start
    test    r11d, r11d
    jnz     .not_start
    mov     qword [rsp + 16], 1
    jmp     .write

.not_start:
    mov     rax, 0x7fffffffffffffff
    mov     [rsp + 16], rax         ; best = INF

    ; 从上方来
    test    r10d, r10d
    jz      .no_up
    mov     rax, [rsp]
    sub     rax, r13
    mov     rax, [r9 + rax*8]
    mov     [rsp + 24], rax
    xor     edx, edx
    mov     ecx, r10d
    dec     ecx
    jnz     .up_wait
    test    r11d, r11d
    jz      .up_ready
.up_wait:
    mov     rcx, [rbx + rcx*8]
    mov     edx, [rcx + r11*4]
.up_ready:
    movsxd  rdx, edx
    mov     rax, [rsp + 24]
    add     rax, rdx
    add     rax, [rsp + 8]
    mov     [rsp + 16], rax

.no_up:
    ; 从左方来
    test    r11d, r11d
    jz      .no_left
    mov     rax, [rsp]
    dec     rax
    mov     rax, [r9 + rax*8]
    mov     [rsp + 24], rax
    xor     edx, edx
    test    r10d, r10d
    jnz     .left_wait
    mov     ecx, r11d
    dec     ecx
    jz      .left_ready
.left_wait:
    mov     rcx, [rbx + r10*8]
    mov     edx, [rcx + r11*4 - 4]
.left_ready:
    movsxd  rdx, edx
    mov     rax, [rsp + 24]
    add     rax, rdx
    add     rax, [rsp + 8]
    cmp     rax, [rsp + 16]
    jge     .no_left
    mov     [rsp + 16], rax

.no_left:
.write:
    mov     rax, [rsp]
    mov     rdx, [rsp + 16]
    mov     [r9 + rax*8], rdx

.next_col:
    inc     r11d
    jmp     .col
.next_row:
    inc     r10d
    jmp     .row

.fin:
    mov     eax, r15d
    dec     eax
    movsxd  rax, eax
    mov     rax, [r9 + rax*8]

    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
