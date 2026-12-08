; LeetCode 3244. Shortest Distance After Road Addition Queries II
; int *shortestDistanceAfterQueries(int n, int **queries, int queriesSize,
;                                   int *queriesColSize, int *returnSize)
; 维护 nxt[x]：从 x 出发可跳到的下一个仍“保留”的城市；初始 nxt[x]=x+1。
; 距离初值为 n-1。查询 u -> v 时，从 nxt[u] 开始把 < v 的中间城市
; 逐个删除（每个城市只会被删一次），每删一个距离减一。
;
; System V AMD64 ABI: edi = n, rsi = queries, edx = queriesSize,
;                     rcx = queriesColSize, r8 = returnSize

default rel

section .bss
align 4
skip_next:
    resd 100005
q_res:
    resd 100005

section .text
global shortestDistanceAfterQueries
shortestDistanceAfterQueries:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; queries
    mov     r14d, edx               ; queriesSize
    mov     r15, r8                 ; returnSize

    lea     r9, [rel skip_next]
    xor     ecx, ecx
.init:
    mov     eax, r12d
    dec     eax
    cmp     ecx, eax
    jge     .init_done
    lea     edx, [rcx + 1]
    mov     dword [r9 + rcx*4], edx
    inc     ecx
    jmp     .init
.init_done:
    mov     ebx, r12d
    dec     ebx                     ; distance = n - 1

    xor     ebp, ebp                ; query index
.query:
    cmp     ebp, r14d
    jge     .done
    mov     rax, [r13 + rbp*8]
    mov     ecx, dword [rax]        ; u
    mov     esi, dword [rax + 4]    ; v
    mov     edx, r12d
    dec     edx
    cmp     ecx, edx
    jge     .store
    mov     r10d, dword [r9 + rcx*4]
    cmp     r10d, -1
    je      .store
    cmp     r10d, esi
    jge     .store

    mov     r11d, r10d              ; node = nxt[u]
.remove:
    cmp     r11d, esi
    jge     .set_u
    mov     r10d, dword [r9 + r11*4]
    mov     dword [r9 + r11*4], -1
    dec     ebx
    mov     r11d, r10d
    jmp     .remove
.set_u:
    mov     dword [r9 + rcx*4], esi
.store:
    lea     rdi, [rel q_res]
    mov     dword [rdi + rbp*4], ebx
    inc     ebp
    jmp     .query

.done:
    mov     dword [r15], r14d
    lea     rax, [rel q_res]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
