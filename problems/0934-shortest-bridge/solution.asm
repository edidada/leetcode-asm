; LeetCode 934. Shortest Bridge
; int shortestBridge(int** grid, int gridSize, int* gridColSize)
;
; 先用 DFS（显式栈）把第一座岛的所有格子标成 2，并作为多源 BFS 的起点入队；
; 之后逐层外扩，第一次碰到值为 1 的格子时的层数就是最短桥长。

%define MAXC 10000

section .bss
align 4
qr:   resd MAXC
qc:   resd MAXC
sr:   resd MAXC
sc:   resd MAXC
qtail: resd 1

section .text
global shortestBridge
shortestBridge:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi           ; grid
    mov     r12d, esi          ; n
    mov     r13d, [rdx]        ; 列数

    ; 找第一座岛的一个 1
    xor     r9d, r9d           ; 行
.findr:
    cmp     r9d, r12d
    jge     .zerr
    xor     r10d, r10d         ; 列
.findc:
    cmp     r10d, r13d
    jge     .nextr
    movsxd  rax, r9d
    mov     rsi, [rbx + rax*8]
    movsxd  rcx, r10d
    cmp     dword [rsi + rcx*4], 1
    je      .found
    inc     r10d
    jmp     .findc
.nextr:
    inc     r9d
    jmp     .findr
.found:
    ; 标记并压栈/入队
    movsxd  rax, r9d
    mov     rsi, [rbx + rax*8]
    movsxd  rcx, r10d
    mov     dword [rsi + rcx*4], 2
    lea     rdi, [rel sr]
    lea     rsi, [rel sc]
    mov     [rdi], r9d
    mov     [rsi], r10d
    lea     rdi, [rel qr]
    lea     rsi, [rel qc]
    mov     [rdi], r9d
    mov     [rsi], r10d
    mov     r14d, 1            ; DFS 栈顶
    mov     ebp, 1             ; BFS 队列尾

.dfs:
    test    r14d, r14d
    jz      .bfs
    dec     r14d
    movsxd  rcx, r14d
    lea     rdi, [rel sr]
    mov     r9d, [rdi + rcx*4]
    lea     rsi, [rel sc]
    mov     r10d, [rsi + rcx*4]
    xor     r8d, r8d           ; 方向
.dir:
    cmp     r8d, 4
    jge     .dfs
    mov     eax, r9d
    mov     edx, r10d
    cmp     r8d, 0
    jne     .d1
    dec     eax
    jmp     .chk
.d1:
    cmp     r8d, 1
    jne     .d2
    inc     eax
    jmp     .chk
.d2:
    cmp     r8d, 2
    jne     .d3
    dec     edx
    jmp     .chk
.d3:
    inc     edx
.chk:
    test    eax, eax
    js      .dnext
    cmp     eax, r12d
    jge     .dnext
    test    edx, edx
    js      .dnext
    cmp     edx, r13d
    jge     .dnext
    movsxd  rcx, eax
    mov     r11, [rbx + rcx*8]
    movsxd  rcx, edx
    cmp     dword [r11 + rcx*4], 1
    jne     .dnext
    mov     dword [r11 + rcx*4], 2
    movsxd  rcx, r14d
    lea     rdi, [rel sr]
    mov     [rdi + rcx*4], eax
    lea     rsi, [rel sc]
    mov     [rsi + rcx*4], edx
    inc     r14d
    movsxd  rcx, ebp
    lea     rdi, [rel qr]
    mov     [rdi + rcx*4], eax
    lea     rsi, [rel qc]
    mov     [rsi + rcx*4], edx
    inc     ebp
.dnext:
    inc     r8d
    jmp     .dir

.bfs:
    lea     rax, [rel qtail]
    mov     [rax], ebp         ; 队列尾 = 岛的大小
    xor     r14d, r14d         ; head
    mov     r15d, ebp          ; 本层结束位置
    xor     ebp, ebp           ; 层数
.level:
    cmp     r14d, r15d
    jge     .zerr
.bl:
    cmp     r14d, r15d
    jge     .bnext
    movsxd  rcx, r14d
    lea     rdi, [rel qr]
    mov     r9d, [rdi + rcx*4]
    lea     rsi, [rel qc]
    mov     r10d, [rsi + rcx*4]
    inc     r14d
    xor     r8d, r8d
.bdir:
    cmp     r8d, 4
    jge     .bl
    mov     eax, r9d
    mov     edx, r10d
    cmp     r8d, 0
    jne     .b1
    dec     eax
    jmp     .bchk
.b1:
    cmp     r8d, 1
    jne     .b2
    inc     eax
    jmp     .bchk
.b2:
    cmp     r8d, 2
    jne     .b3
    dec     edx
    jmp     .bchk
.b3:
    inc     edx
.bchk:
    test    eax, eax
    js      .bdnext
    cmp     eax, r12d
    jge     .bdnext
    test    edx, edx
    js      .bdnext
    cmp     edx, r13d
    jge     .bdnext
    movsxd  rcx, eax
    mov     r11, [rbx + rcx*8]
    movsxd  rcx, edx
    mov     edi, [r11 + rcx*4]
    cmp     edi, 1
    je      .hit
    cmp     edi, 0
    jne     .bdnext
    mov     dword [r11 + rcx*4], 2
    lea     rsi, [rel qtail]
    movsxd  r11, dword [rsi]
    lea     rdi, [rel qr]
    mov     [rdi + r11*4], eax
    lea     rdi, [rel qc]
    mov     [rdi + r11*4], edx
    inc     r11d
    mov     [rsi], r11d
.bdnext:
    inc     r8d
    jmp     .bdir
.hit:
    mov     eax, ebp
    jmp     .ret
.bnext:
    lea     rax, [rel qtail]
    mov     r15d, [rax]
    inc     ebp
    jmp     .level
.zerr:
    xor     eax, eax
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits