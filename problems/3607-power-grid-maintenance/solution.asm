; LeetCode 3607. Power Grid Maintenance
; int *processQueries(int c, int **connections, int connectionsSize,
;                     int *connectionsColSize, int **queries, int queriesSize,
;                     int *queriesColSize, int *returnSize)
; 先用并查集求出每个电站所属的连通分量（电网结构不变）。
; 查询只有“下线”操作，因此离线倒序处理：
;   - 正序的 type 2（下线）在倒序中变成“重新上线”，连通分量内的最小在线编号只会变小；
;   - 正序的 type 1（查询）在倒序中直接读当前状态。
;
; System V AMD64 ABI:
;   rdi = c, rsi = connections, edx = connectionsSize, rcx = connectionsColSize,
;   r8 = queries, r9d = queriesSize, [rsp+8] = queriesColSize,
;   [rsp+16] = returnSize

default rel

section .bss
align 8
parent:  resd 100005
rank:    resd 100005
comp:    resd 100005
compmin: resd 100005
online:  resb 100005
out:     resd 200005

section .text
; edi = 结点，返回 eax = 根
dsu_find:
    mov     eax, edi
.f:
    mov     edx, [rbx + rax*4]
    cmp     edx, eax
    je      .done
    mov     eax, edx
    jmp     .f
.done:
    ret

global processQueries
processQueries:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; c
    mov     r13, rsi                ; connections
    mov     r14d, edx               ; connectionsSize
    mov     r15, r8                 ; queries
    mov     ebp, r9d                ; queriesSize
    lea     rbx, [rel parent]

    ; 清空输出缓冲区
    lea     rdi, [rel out]
    xor     eax, eax
    mov     ecx, 200005
    rep stosd

    ; 初始化
    mov     ecx, 1
.init:
    cmp     ecx, r12d
    jg      .init_done
    mov     [rbx + rcx*4], ecx
    lea     rax, [rel rank]
    mov     dword [rax + rcx*4], 0
    lea     rax, [rel online]
    mov     byte [rax + rcx], 1
    lea     rax, [rel compmin]
    lea     edx, [r12 + 1]
    mov     [rax + rcx*4], edx
    inc     ecx
    jmp     .init
.init_done:

    ; 合并所有连接
    xor     ecx, ecx
.union_loop:
    cmp     ecx, r14d
    jge     .union_done
    mov     rax, [r13 + rcx*8]
    mov     r10d, [rax]
    mov     r11d, [rax + 4]

    mov     edi, r10d
    call    dsu_find
    mov     r10d, eax
    mov     edi, r11d
    call    dsu_find
    mov     r11d, eax

    cmp     r10d, r11d
    je      .union_next
    lea     rax, [rel rank]
    mov     edx, [rax + r10*4]
    cmp     edx, [rax + r11*4]
    jge     .no_swap
    xchg    r10d, r11d
.no_swap:
    mov     [rbx + r11*4], r10d
    lea     rax, [rel rank]
    mov     edx, [rax + r10*4]
    cmp     edx, [rax + r11*4]
    jne     .union_next
    inc     edx
    mov     [rax + r10*4], edx
.union_next:
    inc     ecx
    jmp     .union_loop
.union_done:

    ; comp[i] = find(i)
    mov     ecx, 1
.comp_loop:
    cmp     ecx, r12d
    jg      .comp_done
    mov     edi, ecx
    call    dsu_find
    lea     rdx, [rel comp]
    mov     [rdx + rcx*4], eax
    inc     ecx
    jmp     .comp_loop
.comp_done:

    ; 根据所有 type 2 查询确定最终在线状态
    xor     ecx, ecx
.off_loop:
    cmp     ecx, ebp
    jge     .off_done
    mov     rax, [r15 + rcx*8]
    cmp     dword [rax], 2
    jne     .off_next
    mov     edx, [rax + 4]
    lea     rax, [rel online]
    mov     byte [rax + rdx], 0
.off_next:
    inc     ecx
    jmp     .off_loop
.off_done:

    ; 每个连通分量的最小在线编号
    mov     ecx, 1
.min_loop:
    cmp     ecx, r12d
    jg      .min_done
    lea     rax, [rel online]
    cmp     byte [rax + rcx], 0
    je      .min_next
    lea     rax, [rel comp]
    mov     edx, [rax + rcx*4]
    lea     rax, [rel compmin]
    cmp     ecx, [rax + rdx*4]
    jge     .min_next
    mov     [rax + rdx*4], ecx
.min_next:
    inc     ecx
    jmp     .min_loop
.min_done:

    ; 统计 type 1 数量
    xor     r14d, r14d
    xor     ecx, ecx
.cnt_loop:
    cmp     ecx, ebp
    jge     .cnt_done
    mov     rax, [r15 + rcx*8]
    cmp     dword [rax], 1
    jne     .cnt_next
    inc     r14d
.cnt_next:
    inc     ecx
    jmp     .cnt_loop
.cnt_done:

    ; 倒序处理
    mov     r10d, r14d              ; 写入位置
    mov     ecx, ebp
    dec     ecx
.back_loop:
    test    ecx, ecx
    js      .back_done
    mov     rax, [r15 + rcx*8]
    mov     edx, [rax]
    mov     esi, [rax + 4]

    cmp     edx, 2
    je      .undo_off

    ; type 1
    lea     rdi, [rel online]
    cmp     byte [rdi + rsi], 0
    je      .use_comp_min
    mov     r8d, esi
    jmp     .store
.use_comp_min:
    lea     rdi, [rel comp]
    mov     edi, [rdi + rsi*4]
    lea     r8, [rel compmin]
    mov     r8d, [r8 + rdi*4]
    lea     r9d, [r12 + 1]
    cmp     r8d, r9d
    jl      .store
    mov     r8d, -1
    jmp     .store

.undo_off:
    lea     rdi, [rel online]
    mov     byte [rdi + rsi], 1
    lea     rdi, [rel comp]
    mov     edi, [rdi + rsi*4]
    lea     r8, [rel compmin]
    cmp     esi, [r8 + rdi*4]
    jge     .store_skip
    mov     [r8 + rdi*4], esi
    jmp     .store_skip

.store:
    dec     r10d
    lea     rdi, [rel out]
    mov     [rdi + r10*4], r8d
.store_skip:
    dec     ecx
    jmp     .back_loop
.back_done:

    mov     rax, [rsp + 64]         ; returnSize
    mov     [rax], r14d
    lea     rax, [rel out]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
