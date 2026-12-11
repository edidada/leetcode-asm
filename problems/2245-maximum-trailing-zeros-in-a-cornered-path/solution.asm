; LeetCode 2245. Maximum Trailing Zeros in a Cornered Path
; int maxTrailingZeros(int** grid, int gridSize, int* gridColSize)
;
; 尾零数 = min(路径上 2 的因子总数, 5 的因子总数)。
; 先做行前缀 R2/R5 与列前缀 C2/C5，再对每个格子枚举四种拐角组合：
; 竖段（含本格）+ 横段（不含本格），取 min 的最大值。

section .bss
R2: resd 1002001
R5: resd 1002001
C2: resd 1002001
C5: resd 1002001
u2: resd 1
u5: resd 1
d2v: resd 1
d5v: resd 1
l2: resd 1
l5: resd 1
r2v: resd 1
r5v: resd 1
best45: resd 1

section .text
global maxTrailingZeros
maxTrailingZeros:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; grid
    mov     r12d, esi                ; m
    mov     r13d, [rdx]              ; n
    ; ---------- 行前缀 ----------
    xor     r14d, r14d
.i:
    cmp     r14d, r12d
    jge     .idone
    movsxd  rax, r14d
    mov     r15, [rbx + rax*8]
    mov     eax, r14d
    mov     edx, r13d
    inc     edx
    imul    eax, edx
    movsxd  r11, eax                 ; rbase
    lea     r8, [rel R2]
    lea     r9, [rel R5]
    mov     dword [r8 + r11*4], 0
    mov     dword [r9 + r11*4], 0
    xor     ecx, ecx
.j:
    cmp     ecx, r13d
    jge     .jd
    movsxd  rax, ecx
    mov     ebp, [r15 + rax*4]
    ; c2
    xor     edi, edi
    mov     eax, ebp
.q2:
    test    eax, 1
    jnz     .q2d
    shr     eax, 1
    inc     edi
    jmp     .q2
.q2d:
    ; c5
    xor     esi, esi
    mov     eax, ebp
.q5:
    xor     edx, edx
    mov     ebp, 5
    div     ebp
    test    edx, edx
    jnz     .q5d
    inc     esi
    jmp     .q5
.q5d:
    lea     rax, [r11 + rcx]
    movsxd  rax, eax
    mov     edx, [r8 + rax*4]
    add     edx, edi
    lea     rax, [r11 + rcx + 1]
    movsxd  rax, eax
    mov     [r8 + rax*4], edx
    lea     rax, [r11 + rcx]
    movsxd  rax, eax
    mov     edx, [r9 + rax*4]
    add     edx, esi
    lea     rax, [r11 + rcx + 1]
    movsxd  rax, eax
    mov     [r9 + rax*4], edx
    inc     ecx
    jmp     .j
.jd:
    inc     r14d
    jmp     .i
.idone:
    ; ---------- 列前缀 ----------
    xor     ecx, ecx                 ; j
.jc:
    cmp     ecx, r13d
    jge     .jcd
    lea     r8, [rel C2]
    lea     r9, [rel C5]
    movsxd  rax, ecx
    mov     dword [r8 + rax*4], 0
    mov     dword [r9 + rax*4], 0
    xor     r14d, r14d
.ic:
    cmp     r14d, r12d
    jge     .icd
    ; c2 = R2[i][j+1]-R2[i][j]
    mov     eax, r14d
    mov     edx, r13d
    inc     edx
    imul    eax, edx
    add     eax, ecx
    movsxd  r11, eax
    lea     r8, [rel R2]
    mov     edi, [r8 + r11*4 + 4]
    sub     edi, [r8 + r11*4]
    lea     r8, [rel R5]
    mov     esi, [r8 + r11*4 + 4]
    sub     esi, [r8 + r11*4]
    ; C[i+1][j] = C[i][j] + c
    mov     eax, r14d
    inc     eax
    imul    eax, r13d
    add     eax, ecx
    movsxd  r10, eax
    mov     eax, r10d
    sub     eax, r13d
    movsxd  rax, eax
    lea     r8, [rel C2]
    mov     edx, [r8 + rax*4]
    add     edx, edi
    mov     [r8 + r10*4], edx
    lea     r8, [rel C5]
    mov     edx, [r8 + rax*4]
    add     edx, esi
    mov     [r8 + r10*4], edx
    inc     r14d
    jmp     .ic
.icd:
    inc     ecx
    jmp     .jc
.jcd:
    ; ---------- 枚举 ----------
    mov     dword [rel best45], 0
    xor     r14d, r14d
.ei:
    cmp     r14d, r12d
    jge     .done
    xor     r15d, r15d
.ej:
    cmp     r15d, r13d
    jge     .ejd
    ; rbase = i*(n+1), cbase = i*n + j, cbase1 = (i+1)*n + j
    mov     eax, r14d
    mov     edx, r13d
    inc     edx
    imul    eax, edx
    movsxd  rbp, eax                 ; rbase
    mov     eax, r14d
    imul    eax, r13d
    add     eax, r15d
    movsxd  r10, eax                 ; cbase
    mov     eax, r10d
    add     eax, r13d
    movsxd  r11, eax                 ; cbase + n
    ; up（含本格）= C2[cbase1]
    lea     r8, [rel C2]
    mov     eax, [r8 + r11*4]
    mov     [rel u2], eax
    lea     r8, [rel C5]
    mov     eax, [r8 + r11*4]
    mov     [rel u5], eax
    ; 列总 = C2[(m-1)*n + j + n] = C2[m*n + j]
    mov     eax, r12d
    imul    eax, r13d
    add     eax, r15d
    movsxd  r9, eax
    lea     r8, [rel C2]
    mov     eax, [r8 + r9*4]
    sub     eax, dword [rel u2]
    add     eax, dword [rel u2]      ; 保持列总
    ; down（含本格）= 列总 - C2[cbase]
    lea     r8, [rel C2]
    mov     edx, [r8 + r9*4]         ; 列总 2
    sub     edx, [r8 + r10*4]        ; down2
    mov     [rel d2v], edx
    lea     r8, [rel C5]
    mov     edx, [r8 + r9*4]
    sub     edx, [r8 + r10*4]
    mov     [rel d5v], edx
    ; left（不含本格）= R2[rbase + j]；right = R2[rbase + n] - R2[rbase + j + 1]
    lea     r9, [rbp + r15]          ; ridx = rbase + j
    lea     r8, [rel R2]
    mov     eax, [r8 + r9*4]
    mov     [rel l2], eax
    lea     r8, [rel R5]
    mov     eax, [r8 + r9*4]
    mov     [rel l5], eax
    mov     eax, r13d
    movsxd  rax, eax
    lea     rdi, [rbp + rax]         ; rbase + n
    lea     r8, [rel R2]
    mov     edx, [r8 + rdi*4]
    lea     rsi, [r9 + 1]
    sub     edx, [r8 + rsi*4]
    mov     [rel r2v], edx
    lea     r8, [rel R5]
    mov     edx, [r8 + rdi*4]
    sub     edx, [r8 + rsi*4]
    mov     [rel r5v], edx
    ; 四种组合
    mov     ecx, 0                   ; 0..3
.combo:
    cmp     ecx, 4
    jge     .combod
    ; 竖段
    mov     edx, [rel u2]
    mov     esi, [rel u5]
    test    ecx, 2
    jz      .vert
    mov     edx, [rel d2v]
    mov     esi, [rel d5v]
.vert:
    ; 横段
    mov     edi, [rel l2]
    mov     r8d, [rel l5]
    test    ecx, 1
    jz      .horz
    mov     edi, [rel r2v]
    mov     r8d, [rel r5v]
.horz:
    add     edx, edi                 ; t2
    add     esi, r8d                 ; t5
    cmp     edx, esi
    jle     .m
    mov     eax, esi
    jmp     .m2
.m:
    mov     eax, edx
.m2:
    cmp     eax, [rel best45]
    jle     .cnext
    mov     [rel best45], eax
.cnext:
    inc     ecx
    jmp     .combo
.combod:
    inc     r15d
    jmp     .ej
.ejd:
    inc     r14d
    jmp     .ei
.done:
    mov     eax, [rel best45]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
