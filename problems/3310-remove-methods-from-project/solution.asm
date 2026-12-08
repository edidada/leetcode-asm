; LeetCode 3310. Remove Methods From Project
; int *remainingMethods(int n, int k, int **invocations, int invocationsSize,
;                       int *invocationsColSize, int *returnSize)
; 先求从 k 出发可达的“可疑方法”集合；若存在集合外的方法调用集合内的方法，
; 则所有方法都必须保留；否则返回未标记的方法（升序）。
;
; System V AMD64 ABI: rdi = n, esi = k, rdx = invocations, ecx = invocationsSize,
;                     r8 = invocationsColSize, r9 = returnSize

default rel

section .bss
align 4
t3310_head:
    resd 100005
t3310_next:
    resd 100005
t3310_to:
    resd 100005
t3310_susp:
    resb 100005
t3310_stack:
    resd 100005
t3310_res:
    resd 100005

section .text
global remainingMethods
remainingMethods:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi               ; n
    mov     r13d, esi               ; k
    mov     r14, rdx                ; invocations
    mov     r15d, ecx               ; invocationsSize
    mov     rbx, r9                 ; returnSize

    ; 清空可疑标记
    lea     rdi, [rel t3310_susp]
    xor     eax, eax
    mov     ecx, r12d
    rep stosb

    ; 清空输出缓冲
    lea     rdi, [rel t3310_res]
    xor     eax, eax
    mov     ecx, r12d
    rep stosd

    ; head[0..n-1] = -1
    lea     rdi, [rel t3310_head]
    mov     eax, -1
    mov     ecx, r12d
    rep stosd

    ; 建立邻接表（head / next / to）
    lea     r8, [rel t3310_head]
    lea     r9, [rel t3310_next]
    lea     r10, [rel t3310_to]
    xor     ecx, ecx
.build:
    cmp     ecx, r15d
    jge     .bfs_setup
    mov     rax, qword [r14 + rcx*8]
    mov     edx, dword [rax]        ; u
    mov     esi, dword [rax + 4]    ; v
    mov     eax, dword [r8 + rdx*4]
    mov     dword [r9 + rcx*4], eax
    mov     dword [r8 + rdx*4], ecx
    mov     dword [r10 + rcx*4], esi
    inc     ecx
    jmp     .build

.bfs_setup:
    lea     rdi, [rel t3310_susp]
    lea     r8, [rel t3310_stack]
    lea     r10, [rel t3310_head]
    lea     r11, [rel t3310_next]
    lea     rbp, [rel t3310_to]
    mov     byte [rdi + r13], 1
    mov     dword [r8], r13d
    mov     r9d, 1
.bfs:
    test    r9d, r9d
    jz      .check
    dec     r9d
    mov     edx, dword [r8 + r9*4]  ; u
    mov     eax, dword [r10 + rdx*4]
.edge:
    cmp     eax, -1
    je      .bfs
    mov     ecx, dword [rbp + rax*4] ; v
    cmp     byte [rdi + rcx], 0
    jne     .edge_next
    mov     byte [rdi + rcx], 1
    mov     dword [r8 + r9*4], ecx
    inc     r9d
.edge_next:
    mov     eax, dword [r11 + rax*4]
    jmp     .edge

.check:
    xor     ecx, ecx
.chk_loop:
    cmp     ecx, r15d
    jge     .filter
    mov     rax, qword [r14 + rcx*8]
    mov     edx, dword [rax]
    cmp     byte [rdi + rdx], 0
    jne     .chk_next
    mov     esi, dword [rax + 4]
    cmp     byte [rdi + rsi], 0
    je      .chk_next
    jmp     .all
.chk_next:
    inc     ecx
    jmp     .chk_loop

.all:
    lea     r8, [rel t3310_res]
    xor     ecx, ecx
.fill_all:
    cmp     ecx, r12d
    jge     .all_done
    mov     dword [r8 + rcx*4], ecx
    inc     ecx
    jmp     .fill_all
.all_done:
    mov     dword [rbx], r12d
    mov     rax, r8
    jmp     .ret

.filter:
    lea     r8, [rel t3310_res]
    xor     ecx, ecx
    xor     edx, edx
.filt_loop:
    cmp     ecx, r12d
    jge     .filt_done
    cmp     byte [rdi + rcx], 0
    jne     .filt_next
    mov     dword [r8 + rdx*4], ecx
    inc     edx
.filt_next:
    inc     ecx
    jmp     .filt_loop
.filt_done:
    mov     dword [rbx], edx
    mov     rax, r8

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
