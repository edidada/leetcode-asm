; LeetCode 2192. All Ancestors of a Node in a Directed Acyclic Graph
; int** getAncestors(int n, int** edges, int edgesSize, int* edgesColSize,
;                    int* returnSize, int** returnColumnSizes)
;
; 从每个节点出发做一次 DFS，能到达的节点都把它记为祖先（位集表示）。

section .bss
ohead92: resd 1005
nxt92:   resd 2005
to92:    resd 2005
vis92:   resd 1005
stk92:   resd 2005
anc92:   resq 16080
rowp92:  resq 1005
cols92:  resd 1005
pool92:  resd 1000005

section .text
global getAncestors
getAncestors:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     r12d, edi                ; n
    mov     rbx, rsi                 ; edges
    mov     r13d, edx                ; edgesSize
    mov     r15, r8                  ; returnSize
    mov     rbp, r9                  ; returnColumnSizes
    mov     [r15], r12d
    ; 清空
    xor     ecx, ecx
.z:
    cmp     ecx, r12d
    jge     .zd
    movsxd  rax, ecx
    lea     r9, [rel ohead92]
    mov     dword [r9 + rax*4], -1
    ; 位集清零
    mov     r10d, ecx
    shl     r10d, 4
    lea     r9, [rel anc92]
    mov     qword [r9 + r10*8], 0
    mov     qword [r9 + r10*8 + 8], 0
    mov     qword [r9 + r10*8 + 16], 0
    mov     qword [r9 + r10*8 + 24], 0
    mov     qword [r9 + r10*8 + 32], 0
    mov     qword [r9 + r10*8 + 40], 0
    mov     qword [r9 + r10*8 + 48], 0
    mov     qword [r9 + r10*8 + 56], 0
    mov     qword [r9 + r10*8 + 64], 0
    mov     qword [r9 + r10*8 + 72], 0
    mov     qword [r9 + r10*8 + 80], 0
    mov     qword [r9 + r10*8 + 88], 0
    mov     qword [r9 + r10*8 + 96], 0
    mov     qword [r9 + r10*8 + 104], 0
    mov     qword [r9 + r10*8 + 112], 0
    mov     qword [r9 + r10*8 + 120], 0
    inc     ecx
    jmp     .z
.zd:
    ; 建出边表
    xor     ecx, ecx
.b:
    cmp     ecx, r13d
    jge     .bd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    movsxd  r8, dword [rdx]          ; from
    movsxd  r11, dword [rdx + 4]     ; to
    lea     r9, [rel to92]
    mov     [r9 + rax*4], r11d
    lea     r9, [rel ohead92]
    mov     edx, [r9 + r8*4]
    lea     r10, [rel nxt92]
    mov     [r10 + rax*4], edx
    mov     [r9 + r8*4], ecx
    inc     ecx
    jmp     .b
.bd:
    ; 逐起点 DFS
    xor     r14d, r14d               ; u
.u:
    cmp     r14d, r12d
    jge     .ud
    ; 清 visited
    xor     ecx, ecx
.cv:
    cmp     ecx, r12d
    jge     .cvd
    movsxd  rax, ecx
    lea     r9, [rel vis92]
    mov     dword [r9 + rax*4], 0
    inc     ecx
    jmp     .cv
.cvd:
    movsxd  rax, r14d
    lea     r9, [rel vis92]
    mov     dword [r9 + rax*4], 1
    lea     r9, [rel stk92]
    mov     [r9], r14d
    mov     r15d, 1                  ; 栈顶（个数）
.dfs:
    test    r15d, r15d
    jz      .dfsd
    dec     r15d
    lea     r9, [rel stk92]
    movsxd  rax, r15d
    mov     r8d, [r9 + rax*4]        ; x
    lea     r9, [rel ohead92]
    movsxd  rax, r8d
    mov     ecx, [r9 + rax*4]        ; 边下标
.eg:
    cmp     ecx, -1
    je      .dfs
    lea     r9, [rel to92]
    movsxd  rax, ecx
    mov     r10d, [r9 + rax*4]       ; v
    lea     r9, [rel vis92]
    movsxd  rax, r10d
    cmp     dword [r9 + rax*4], 0
    jne     .egn
    mov     dword [r9 + rax*4], 1
    ; anc[v] 置位 u
    mov     eax, r14d
    shr     eax, 6                   ; 字号
    mov     edi, r14d
    and     edi, 63
    mov     rsi, 1
    mov     r11, rcx
    mov     rcx, rdi
    shl     rsi, cl
    mov     rcx, r11
    mov     edx, r10d
    shl     edx, 4
    add     edx, eax
    movsxd  rdx, edx
    lea     rdi, [rel anc92]
    or      [rdi + rdx*8], rsi
    ; 入栈
    lea     r9, [rel stk92]
    movsxd  rax, r15d
    mov     [r9 + rax*4], r10d
    inc     r15d
.egn:
    lea     r9, [rel nxt92]
    movsxd  rax, ecx
    mov     ecx, [r9 + rax*4]
    jmp     .eg
.dfsd:
    inc     r14d
    jmp     .u
.ud:
    ; 输出（按位号升序）
    xor     r14d, r14d               ; i
    xor     r13d, r13d               ; 池游标
.oi:
    cmp     r14d, r12d
    jge     .oid
    lea     r8, [rel rowp92]
    movsxd  rax, r13d
    lea     rdx, [rel pool92]
    lea     rdx, [rdx + rax*4]
    movsxd  rax, r14d
    mov     [r8 + rax*8], rdx
    xor     r15d, r15d               ; 个数
    xor     r10d, r10d               ; 位号
.obit:
    cmp     r10d, 1000
    jge     .obd
    mov     eax, r14d
    shl     eax, 4
    mov     edi, r10d
    shr     edi, 6
    add     eax, edi
    movsxd  rax, eax
    lea     r9, [rel anc92]
    mov     rsi, [r9 + rax*8]
    mov     ecx, r10d
    and     ecx, 63
    bt      rsi, rcx
    jnc     .obn
    movsxd  rdx, r13d
    lea     r8, [rel pool92]
    mov     [r8 + rdx*4], r10d
    inc     r13d
    inc     r15d
.obn:
    inc     r10d
    jmp     .obit
.obd:
    lea     r8, [rel cols92]
    movsxd  rax, r14d
    mov     [r8 + rax*4], r15d
    inc     r14d
    jmp     .oi
.oid:
    lea     rax, [rel rowp92]
    lea     rcx, [rel cols92]
    mov     [rbp], rcx
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
