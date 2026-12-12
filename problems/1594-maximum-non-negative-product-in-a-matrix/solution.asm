; LeetCode 1594. Maximum Non Negative Product in a Matrix
; int maxProductPath(int** grid, int gridSize, int* gridColSize)
;
; 每个格子同时记录最大、最小乘积（负数乘负数可能变最大）。

section .bss
mx94: resq 400
mn94: resq 400

section .text
global maxProductPath
maxProductPath:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 96
    mov     rbp, rsp

    mov     rbx, rdi
    mov     r12d, esi                ; 行
    mov     r13d, [rdx]              ; 列
    lea     r14, [rel mx94]
    lea     r15, [rel mn94]
    xor     r8d, r8d                 ; i
.i:
    cmp     r8d, r12d
    jge     .id
    xor     r9d, r9d                 ; j
.j:
    cmp     r9d, r13d
    jge     .jd
    mov     [rbp], r8
    mov     [rbp+8], r9
    movsxd  rax, r8d
    mov     rax, [rbx + rax*8]
    movsxd  rcx, r9d
    movsxd  rcx, dword [rax + rcx*4] ; v
    mov     [rbp+16], rcx
    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d
    cdqe
    mov     [rbp+24], rax            ; 线性下标
    test    r8d, r8d
    jnz     .calc
    test    r9d, r9d
    jnz     .calc
    mov     [r14 + rax*8], rcx
    mov     [r15 + rax*8], rcx
    jmp     .nx
.calc:
    mov     rax, 0x7FFFFFFFFFFFFFFF
    neg     rax
    mov     r10, rax                 ; best_max 初始为 -INF
    mov     r11, 0x7FFFFFFFFFFFFFFF  ; best_min 初始为 +INF
    ; 上方
    test    r8d, r8d
    jz      .noup
    mov     eax, r8d
    dec     eax
    imul    eax, r13d
    add     eax, r9d
    cdqe
    mov     rdi, [r14 + rax*8]       ; a
    mov     rsi, [r15 + rax*8]       ; b
    mov     rcx, [rbp+16]
    mov     rax, rdi
    imul    rax, rcx
    call    upd94
    mov     rax, rsi
    imul    rax, rcx
    call    upd94
.noup:
    ; 左方
    test    r9d, r9d
    jz      .noleft
    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d
    dec     eax
    cdqe
    mov     rdi, [r14 + rax*8]
    mov     rsi, [r15 + rax*8]
    mov     rcx, [rbp+16]
    mov     rax, rdi
    imul    rax, rcx
    call    upd94
    mov     rax, rsi
    imul    rax, rcx
    call    upd94
.noleft:
    mov     rax, [rbp+24]
    mov     [r14 + rax*8], r10
    mov     [r15 + rax*8], r11
.nx:
    mov     r8, [rbp]
    mov     r9, [rbp+8]
    inc     r9d
    jmp     .j
.jd:
    inc     r8d
    jmp     .i
.id:
    mov     eax, r12d
    dec     eax
    imul    eax, r13d
    mov     ecx, r13d
    dec     ecx
    add     eax, ecx
    cdqe
    mov     rax, [r14 + rax*8]
    test    rax, rax
    js      .neg
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx
    jmp     .ret
.neg:
    mov     eax, -1
.ret:
    add     rsp, 96
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

; rax = 候选，更新 r10（最大）/ r11（最小）
upd94:
    cmp     rax, r10
    jle     .n1
    mov     r10, rax
.n1:
    cmp     rax, r11
    jge     .n2
    mov     r11, rax
.n2:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
