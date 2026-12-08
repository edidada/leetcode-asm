; LeetCode 3528. Unit Conversion I
; int *baseUnitConversions(int **conversions, int conversionsSize,
;                          int *conversionsColSize, int *returnSize)
; conversions 是根为 0 的有向树：1 source = factor target。
; 从 0 开始 BFS，result[target] = result[source] * factor mod 1e9+7。
;
; System V AMD64 ABI:
;   rdi = conversions, esi = conversionsSize, rdx = conversionsColSize,
;   rcx = returnSize

default rel

section .bss
align 4
uc_head:
    resd 100005
uc_to:
    resd 100005
uc_w:
    resd 100005
uc_next:
    resd 100005
uc_res:
    resd 100005
uc_queue:
    resd 100005

section .text
global baseUnitConversions
baseUnitConversions:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; conversions
    mov     r13d, esi               ; 边数
    lea     r14d, [r13d + 1]        ; 单位数 n
    mov     [rsp], rcx              ; returnSize 指针

    lea     rbx, [rel uc_head]
    lea     rbp, [rel uc_res]
    lea     r15, [rel uc_queue]
    lea     r8, [rel uc_to]
    lea     r9, [rel uc_w]
    lea     r10, [rel uc_next]

    ; 初始化 head = -1，result = 0
    xor     ecx, ecx
.init:
    cmp     ecx, r14d
    jge     .init_done
    mov     dword [rbx + rcx*4], -1
    mov     dword [rbp + rcx*4], 0
    inc     ecx
    jmp     .init
.init_done:

    ; 建立邻接表
    xor     ecx, ecx
.edge:
    cmp     ecx, r13d
    jge     .built
    movsxd  rax, ecx
    mov     rsi, [r12 + rax*8]
    mov     edx, [rsi]              ; source
    mov     edi, [rsi + 4]          ; target
    mov     r11d, [rsi + 8]         ; factor
    movsxd  rdx, edx
    mov     [r8 + rax*4], edi
    mov     [r9 + rax*4], r11d
    mov     esi, [rbx + rdx*4]
    mov     [r10 + rax*4], esi
    mov     [rbx + rdx*4], ecx
    inc     ecx
    jmp     .edge
.built:

    ; BFS，result[0] = 1
    mov     dword [rbp], 1
    xor     esi, esi                ; 队首
    xor     r13d, r13d              ; 队尾（复用边数寄存器）
    mov     dword [r15], 0
    inc     r13d

.bfs:
    cmp     esi, r13d
    jge     .bfs_done
    movsxd  rax, esi
    mov     eax, [r15 + rax*4]      ; u
    inc     esi
    movsxd  rcx, eax
    mov     eax, [rbp + rcx*4]      ; result[u]
    mov     [rsp + 8], eax
    mov     r11d, [rbx + rcx*4]     ; e = head[u]

.edge_loop:
    cmp     r11d, -1
    je      .bfs

    movsxd  rax, r11d
    mov     edi, [r8 + rax*4]       ; v
    movsxd  rdi, edi
    mov     r11d, [r10 + rax*4]     ; next[e]
    mov     edx, [r9 + rax*4]       ; factor

    mov     eax, [rsp + 8]
    imul    rax, rdx
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx

    mov     [rbp + rdi*4], edx      ; result[v] = 余数
    movsxd  rdx, r13d
    mov     [r15 + rdx*4], edi
    inc     r13d
    jmp     .edge_loop

.bfs_done:
    mov     rax, [rsp]
    mov     [rax], r14d             ; returnSize = n
    mov     rax, rbp
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
