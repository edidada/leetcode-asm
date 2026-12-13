; LeetCode 417. Pacific Atlantic Water Flow
; int **pacificAtlantic(int **heights, int heightsSize, int *heightsColSize,
;                       int *returnSize, int **returnColumnSizes)
; 多源 DFS：先从上/左边界泛洪标记太平洋可达格，再从下/右边界标记大西洋可达格，最后取交集。
;
; 静态上限 200x200（40000 格）。

default rel

extern malloc

section .text
global pacificAtlantic
pacificAtlantic:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     qword [rel hv417], rdi
    mov     dword [rel rows417], esi
    mov     eax, dword [rdx]
    mov     dword [rel cols417], eax
    mov     qword [rel rs417], rcx
    mov     qword [rel rcs417], r8

    ; 清零标记数组
    lea     rdi, [rel pac417]
    xor     eax, eax
    mov     ecx, 40000
    rep stosb
    lea     rdi, [rel atl417]
    xor     eax, eax
    mov     ecx, 40000
    rep stosb

    ; ---- 太平洋种子：第一行 + 第一列 ----
    lea     rbx, [rel pac417]
    lea     r12, [rel stack417]
    mov     dword [rel sp417], 0
    xor     r8d, r8d
    mov     r9d, dword [rel cols417]
.pt:
    cmp     r8d, r9d
    jge     .pl
    mov     eax, r8d
    cmp     byte [rbx + rax], 0
    jne     .pt_next
    mov     byte [rbx + rax], 1
    mov     edx, dword [rel sp417]
    mov     dword [r12 + rdx*4], eax
    inc     edx
    mov     dword [rel sp417], edx
.pt_next:
    inc     r8d
    jmp     .pt
.pl:
    xor     r8d, r8d
.ploop:
    cmp     r8d, dword [rel rows417]
    jge     .prun
    mov     eax, r8d
    imul    eax, dword [rel cols417]
    cmp     byte [rbx + rax], 0
    jne     .pl_next
    mov     byte [rbx + rax], 1
    mov     edx, dword [rel sp417]
    mov     dword [r12 + rdx*4], eax
    inc     edx
    mov     dword [rel sp417], edx
.pl_next:
    inc     r8d
    jmp     .ploop
.prun:
    lea     rdi, [rel pac417]
    call    pa_run

    ; ---- 大西洋种子：最后一行 + 最后一列 ----
    lea     rbx, [rel atl417]
    mov     dword [rel sp417], 0
    mov     r9d, dword [rel rows417]
    dec     r9d
    imul    r9d, dword [rel cols417]     ; 最后一行的首索引
    xor     r8d, r8d
.atb:
    cmp     r8d, dword [rel cols417]
    jge     .atr
    lea     eax, [r9 + r8]
    cmp     byte [rbx + rax], 0
    jne     .atb_next
    mov     byte [rbx + rax], 1
    mov     edx, dword [rel sp417]
    mov     dword [r12 + rdx*4], eax
    inc     edx
    mov     dword [rel sp417], edx
.atb_next:
    inc     r8d
    jmp     .atb
.atr:
    xor     r8d, r8d
.atc:
    cmp     r8d, dword [rel rows417]
    jge     .arun
    mov     eax, r8d
    inc     eax
    imul    eax, dword [rel cols417]
    dec     eax
    cmp     byte [rbx + rax], 0
    jne     .atc_next
    mov     byte [rbx + rax], 1
    mov     edx, dword [rel sp417]
    mov     dword [r12 + rdx*4], eax
    inc     edx
    mov     dword [rel sp417], edx
.atc_next:
    inc     r8d
    jmp     .atc
.arun:
    lea     rdi, [rel atl417]
    call    pa_run

    ; ---- 取交集并计数 ----
    mov     eax, dword [rel rows417]
    imul    eax, dword [rel cols417]
    mov     dword [rel total417], eax
    xor     r11d, r11d
    xor     ecx, ecx
.cnt:
    cmp     ecx, dword [rel total417]
    jge     .cnt_done
    lea     rdx, [rel pac417]
    cmp     byte [rdx + rcx], 0
    je      .cnt_next
    lea     rdx, [rel atl417]
    cmp     byte [rdx + rcx], 0
    je      .cnt_next
    inc     r11d
.cnt_next:
    inc     ecx
    jmp     .cnt
.cnt_done:
    mov     rcx, qword [rel rs417]
    mov     dword [rcx], r11d
    mov     dword [rel cnt417], r11d

    mov     edi, r11d
    shl     edi, 3
    mov     edi, edi
    call    malloc wrt ..plt
    mov     qword [rel res417], rax
    mov     edi, dword [rel cnt417]
    shl     edi, 2
    mov     edi, edi
    call    malloc wrt ..plt
    mov     qword [rel colres417], rax

    xor     ecx, ecx
    xor     r8d, r8d                     ; 输出下标
.fill:
    cmp     ecx, dword [rel total417]
    jge     .fill_done
    lea     rdx, [rel pac417]
    cmp     byte [rdx + rcx], 0
    je      .fill_next
    lea     rdx, [rel atl417]
    cmp     byte [rdx + rcx], 0
    je      .fill_next

    mov     eax, ecx
    xor     edx, edx
    div     dword [rel cols417]          ; eax = r, edx = c
    mov     dword [rel tmpr417], eax
    mov     dword [rel tmpc417], edx

    mov     edi, 8
    push    rcx
    push    r8
    call    malloc wrt ..plt
    pop     r8
    pop     rcx

    mov     rdx, qword [rel res417]
    mov     qword [rdx + r8*8], rax
    mov     edx, dword [rel tmpr417]
    mov     dword [rax], edx
    mov     edx, dword [rel tmpc417]
    mov     dword [rax + 4], edx
    mov     rdx, qword [rel colres417]
    mov     dword [rdx + r8*4], 2
    inc     r8d
.fill_next:
    inc     ecx
    jmp     .fill
.fill_done:
    mov     rdx, qword [rel colres417]
    mov     rcx, qword [rel rcs417]
    mov     qword [rcx], rdx
    mov     rax, qword [rel res417]

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; rdi = mark 数组；处理静态栈中已入种子的格
pa_run:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r14, rdi
    lea     r15, [rel stack417]
.loop:
    mov     eax, dword [rel sp417]
    test    eax, eax
    jz      .out
    dec     eax
    mov     dword [rel sp417], eax
    mov     ecx, dword [r15 + rax*4]
    mov     eax, ecx
    xor     edx, edx
    div     dword [rel cols417]
    mov     r8d, eax                     ; r
    mov     r9d, edx                     ; c
    mov     rax, qword [rel hv417]
    mov     rax, qword [rax + r8*8]
    mov     r12d, dword [rax + r9*4]     ; 当前高度

    ; 上
    test    r8d, r8d
    jz      .down
    mov     eax, r8d
    dec     eax
    imul    eax, dword [rel cols417]
    add     eax, r9d
    call    try_push
.down:
    mov     eax, r8d
    inc     eax
    cmp     eax, dword [rel rows417]
    jge     .left
    imul    eax, dword [rel cols417]
    add     eax, r9d
    call    try_push
.left:
    test    r9d, r9d
    jz      .right
    mov     eax, r8d
    imul    eax, dword [rel cols417]
    add     eax, r9d
    dec     eax
    call    try_push
.right:
    mov     eax, r9d
    inc     eax
    cmp     eax, dword [rel cols417]
    jge     .loop
    mov     eax, r8d
    imul    eax, dword [rel cols417]
    add     eax, r9d
    inc     eax
    call    try_push
    jmp     .loop
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 入栈：eax = 目标索引，r12d = 当前高度；r8/r9 不变
try_push:
    cmp     byte [r14 + rax], 0
    jne     .tp_ret
    mov     ecx, eax
    xor     edx, edx
    div     dword [rel cols417]
    mov     rsi, qword [rel hv417]
    mov     rsi, qword [rsi + rax*8]
    mov     edi, dword [rsi + rdx*4]
    cmp     edi, r12d
    jb      .tp_ret
    mov     byte [r14 + rcx], 1
    mov     edx, dword [rel sp417]
    mov     dword [r15 + rdx*4], ecx
    inc     edx
    mov     dword [rel sp417], edx
.tp_ret:
    ret

section .bss
pac417:     resb 40000
atl417:     resb 40000
stack417:   resd 40000
hv417:      resq 1
rs417:      resq 1
rcs417:     resq 1
res417:     resq 1
colres417:  resq 1
rows417:    resd 1
cols417:    resd 1
sp417:      resd 1
cnt417:     resd 1
total417:   resd 1
tmpr417:    resd 1
tmpc417:    resd 1

section .note.GNU-stack noalloc noexec nowrite progbits