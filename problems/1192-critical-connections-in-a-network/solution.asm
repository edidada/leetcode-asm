; LeetCode 1192. Critical Connections in a Network
; int** criticalConnections(int n, int** connections, int connectionsSize,
;                           int* connectionsColSize, int* returnSize, int** returnColumnSizes)
;
; Tarjan 求桥：disc/low + 递归 DFS，跳过父边（按边号跳过，避免重边误判）。

extern malloc

section .bss
align 8
tc_deg:   resd 100005
tc_start: resd 100006
tc_adj:   resd 200010
tc_eid:   resd 200010
tc_disc:  resd 100005
tc_low:   resd 100005
tc_timer: resd 1
tc_cnt:   resd 1
tc_buf:   resd 200010

section .text

; edi = u, esi = 父边编号
tc_dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     ebx, edi
    mov     ebp, esi

    mov     eax, [rel tc_timer]
    lea     rcx, [rel tc_disc]
    mov     [rcx + rbx*4], eax
    lea     rcx, [rel tc_low]
    mov     [rcx + rbx*4], eax
    inc     dword [rel tc_timer]

    lea     rcx, [rel tc_start]
    mov     r12d, [rcx + rbx*4]       ; i
    mov     r15d, [rcx + rbx*4 + 4]   ; end
.loop:
    cmp     r12d, r15d
    jge     .done
    lea     rcx, [rel tc_eid]
    movsxd  rax, r12d
    mov     r13d, [rcx + rax*4]       ; 边号
    cmp     r13d, ebp
    je      .next
    lea     rcx, [rel tc_adj]
    mov     r14d, [rcx + rax*4]       ; v
    lea     rcx, [rel tc_disc]
    cmp     dword [rcx + r14*4], -1
    jne     .back
    mov     edi, r14d
    mov     esi, r13d
    call    tc_dfs
    ; low[u] = min(low[u], low[v])
    lea     rcx, [rel tc_low]
    mov     eax, [rcx + r14*4]
    mov     edx, [rcx + rbx*4]
    cmp     eax, edx
    jge     .chk
    mov     [rcx + rbx*4], eax
.chk:
    ; low[v] > disc[u] 则是桥
    lea     rcx, [rel tc_disc]
    mov     edx, [rcx + rbx*4]
    lea     rcx, [rel tc_low]
    mov     eax, [rcx + r14*4]
    cmp     eax, edx
    jle     .next
    lea     rcx, [rel tc_buf]
    movsxd  rdx, dword [rel tc_cnt]
    mov     [rcx + rdx*8], ebx
    mov     [rcx + rdx*8 + 4], r14d
    inc     dword [rel tc_cnt]
    jmp     .next
.back:
    ; 已访问：low[u] = min(low[u], disc[v])
    lea     rcx, [rel tc_disc]
    mov     eax, [rcx + r14*4]
    lea     rcx, [rel tc_low]
    mov     edx, [rcx + rbx*4]
    cmp     eax, edx
    jge     .next
    mov     [rcx + rbx*4], eax
.next:
    inc     r12d
    jmp     .loop
.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global criticalConnections
criticalConnections:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12d, edi                 ; n
    mov     rbx, rsi                  ; connections
    mov     r13d, edx                 ; m
    mov     [rsp], rcx                ; colSize
    mov     [rsp + 8], r8             ; returnSize
    mov     [rsp + 16], r9            ; returnColumnSizes

    ; 度数
    lea     r14, [rel tc_deg]
    mov     ecx, r12d
    xor     eax, eax
    mov     rdi, r14
    rep stosd
    xor     ecx, ecx
.d1:
    cmp     ecx, r13d
    jge     .d1d
    movsxd  rax, ecx
    mov     rax, [rbx + rax*8]
    mov     edx, [rax]
    mov     esi, [rax + 4]
    inc     dword [r14 + rdx*4]
    inc     dword [r14 + rsi*4]
    inc     ecx
    jmp     .d1
.d1d:
    ; 前缀和 -> start
    lea     r15, [rel tc_start]
    xor     ecx, ecx
    xor     eax, eax
.p1:
    cmp     ecx, r12d
    jge     .p1d
    mov     [r15 + rcx*4], eax
    add     eax, [r14 + rcx*4]
    inc     ecx
    jmp     .p1
.p1d:
    mov     [r15 + rcx*4], eax
    ; 填充邻接表（就地用 deg 当游标）
    lea     r14, [rel tc_deg]
    mov     ecx, r12d
    xor     eax, eax
    mov     rdi, r14
    rep stosd
    lea     rbp, [rel tc_adj]
    lea     r11, [rel tc_eid]
    xor     ecx, ecx
.f1:
    cmp     ecx, r13d
    jge     .f1d
    movsxd  rax, ecx
    mov     rax, [rbx + rax*8]
    mov     edx, [rax]
    mov     esi, [rax + 4]
    mov     edi, [r15 + rdx*4]
    add     edi, [r14 + rdx*4]
    inc     dword [r14 + rdx*4]
    movsxd  rdi, edi
    mov     [rbp + rdi*4], esi
    mov     [r11 + rdi*4], ecx
    mov     edi, [r15 + rsi*4]
    add     edi, [r14 + rsi*4]
    inc     dword [r14 + rsi*4]
    movsxd  rdi, edi
    mov     [rbp + rdi*4], edx
    mov     [r11 + rdi*4], ecx
    inc     ecx
    jmp     .f1
.f1d:
    ; disc/low = -1
    lea     rdi, [rel tc_disc]
    mov     ecx, r12d
    mov     eax, -1
    rep stosd
    lea     rdi, [rel tc_low]
    mov     ecx, r12d
    mov     eax, -1
    rep stosd
    mov     dword [rel tc_timer], 0
    mov     dword [rel tc_cnt], 0

    xor     ebp, ebp
.dfs1:
    cmp     ebp, r12d
    jge     .dfs1d
    lea     rcx, [rel tc_disc]
    cmp     dword [rcx + rbp*4], -1
    jne     .dfs1n
    mov     edi, ebp
    mov     esi, -1
    call    tc_dfs
.dfs1n:
    inc     ebp
    jmp     .dfs1
.dfs1d:
    ; 组装返回
    mov     ebp, [rel tc_cnt]
    mov     edi, ebp
    shl     edi, 3
    call    malloc wrt ..plt
    mov     r14, rax
    mov     edi, ebp
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    xor     ecx, ecx
.o1:
    cmp     ecx, ebp
    jge     .o1d
    mov     eax, ecx
    shl     eax, 2
    lea     rdi, [rel tc_buf]
    movsxd  rax, eax
    lea     rdi, [rdi + rax*2]
    movsxd  rax, ecx
    mov     [r14 + rax*8], rdi
    mov     dword [r15 + rax*4], 2
    inc     ecx
    jmp     .o1
.o1d:
    mov     rcx, [rsp + 8]
    mov     [rcx], ebp
    mov     rcx, [rsp + 16]
    mov     [rcx], r15
    mov     rax, r14
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits