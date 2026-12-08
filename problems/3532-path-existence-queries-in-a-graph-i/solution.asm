; LeetCode 3532. Path Existence Queries in a Graph I
; bool *pathQueries(int n, int **edges, int edgesSize, int *edgesColSize,
;                   int **queries, int queriesSize, int *queriesColSize,
;                   int *returnSize)
;
; 每条边带有权重 edges[i][2]（若只有 2 列则权重为 0），
; 每个查询 queries[i] = [u, v, limit]（若只有 2 列则 limit = INT_MAX），
; 问只使用权重 <= limit 的边时 u、v 是否连通。
;
; 做法：边按权重排序，查询按 limit 排序，按阈值逐步并查集合并。
;
; System V AMD64 ABI:
;   rdi = n, rsi = edges, edx = edgesSize, rcx = edgesColSize,
;   r8 = queries, r9d = queriesSize, [rsp+8] = queriesColSize,
;   [rsp+16] = returnSize

default rel

section .bss
align 4
pq_parent:
    resd 100005
pq_size:
    resd 100005
pq_eidx:
    resd 100005
pq_etmp:
    resd 100005
pq_qidx:
    resd 100005
pq_qtmp:
    resd 100005
align 1
pq_ans:
    resb 100005

section .text
global pathQueries
pathQueries:
    mov     r10, [rsp + 8]          ; queriesColSize
    mov     r11, [rsp + 16]         ; returnSize

    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 96

    mov     [rsp + 0], rcx          ; edgesColSize
    mov     [rsp + 8], r10          ; queriesColSize
    mov     [rsp + 16], r11         ; returnSize
    mov     r12d, edi               ; n
    mov     r13, rsi                ; edges
    mov     r14d, edx               ; edgesSize
    mov     r15, r8                 ; queries
    mov     ebx, r9d                ; queriesSize

    lea     rax, [rel pq_eidx]
    mov     [rsp + 32], rax
    lea     rax, [rel pq_etmp]
    mov     [rsp + 40], rax
    lea     rax, [rel pq_qidx]
    mov     [rsp + 48], rax
    lea     rax, [rel pq_qtmp]
    mov     [rsp + 56], rax

    ; 并查集初始化
    lea     r8, [rel pq_parent]
    lea     r9, [rel pq_size]
    xor     ecx, ecx
.dsu_init:
    cmp     ecx, r12d
    jge     .dsu_done
    mov     [r8 + rcx*4], ecx
    mov     dword [r9 + rcx*4], 1
    inc     ecx
    jmp     .dsu_init
.dsu_done:

    ; 边下标初始化
    mov     r8, [rsp + 32]
    xor     ecx, ecx
.ei_init:
    cmp     ecx, r14d
    jge     .esort
    mov     [r8 + rcx*4], ecx
    inc     ecx
    jmp     .ei_init

    ; 按权重归并排序边下标
.esort:
    mov     dword [rsp + 24], 1
.es_outer:
    mov     r10d, [rsp + 24]
    cmp     r10d, r14d
    jge     .es_done
    xor     r11d, r11d
.es_seg:
    mov     r10d, [rsp + 24]
    cmp     r11d, r14d
    jge     .es_pass
    lea     esi, [r11d + r10d]
    cmp     esi, r14d
    jle     .es_mid
    mov     esi, r14d
.es_mid:
    lea     edi, [esi + r10d]
    cmp     edi, r14d
    jle     .es_right
    mov     edi, r14d
.es_right:
    mov     edx, r11d               ; i
    mov     ebp, esi                ; j
    mov     r8d, r11d               ; k

.es_merge:
    cmp     edx, esi
    jge     .es_copy_j
    cmp     ebp, edi
    jge     .es_copy_i
    mov     r9, [rsp + 32]
    mov     eax, [r9 + rdx*4]
    mov     ecx, [r9 + rbp*4]

    xor     r10d, r10d
    mov     r9, [rsp + 0]
    mov     r9d, [r9 + rax*4]
    cmp     r9d, 3
    jl      .es_wa_done
    movsxd  r9, eax
    mov     r9, [r13 + r9*8]
    mov     r10d, [r9 + 8]
.es_wa_done:
    xor     r11d, r11d
    mov     r9, [rsp + 0]
    mov     r9d, [r9 + rcx*4]
    cmp     r9d, 3
    jl      .es_wb_done
    movsxd  r9, ecx
    mov     r9, [r13 + r9*8]
    mov     r11d, [r9 + 8]
.es_wb_done:
    cmp     r10d, r11d
    jl      .es_take_i
    jg      .es_take_j
    cmp     eax, ecx
    jl      .es_take_i
.es_take_j:
    mov     r9, [rsp + 40]
    mov     [r9 + r8*4], ecx
    inc     ebp
    jmp     .es_mnext
.es_take_i:
    mov     r9, [rsp + 40]
    mov     [r9 + r8*4], eax
    inc     edx
.es_mnext:
    inc     r8d
    jmp     .es_merge

.es_copy_i:
    cmp     edx, esi
    jge     .es_seg_done
    mov     r9, [rsp + 32]
    mov     eax, [r9 + rdx*4]
    mov     r9, [rsp + 40]
    mov     [r9 + r8*4], eax
    inc     edx
    inc     r8d
    jmp     .es_copy_i
.es_copy_j:
    cmp     ebp, edi
    jge     .es_seg_done
    mov     r9, [rsp + 32]
    mov     eax, [r9 + rbp*4]
    mov     r9, [rsp + 40]
    mov     [r9 + r8*4], eax
    inc     ebp
    inc     r8d
    jmp     .es_copy_j
.es_seg_done:
    mov     r11d, edi
    jmp     .es_seg

.es_pass:
    mov     r8, [rsp + 32]
    mov     r9, [rsp + 40]
    xor     ecx, ecx
.es_cp:
    cmp     ecx, r14d
    jge     .es_cpd
    mov     eax, [r9 + rcx*4]
    mov     [r8 + rcx*4], eax
    inc     ecx
    jmp     .es_cp
.es_cpd:
    mov     eax, [rsp + 24]
    shl     eax, 1
    mov     [rsp + 24], eax
    jmp     .es_outer
.es_done:

    ; 查询下标初始化
    mov     r8, [rsp + 48]
    xor     ecx, ecx
.qi_init:
    cmp     ecx, ebx
    jge     .qsort
    mov     [r8 + rcx*4], ecx
    inc     ecx
    jmp     .qi_init

    ; 按 limit 归并排序查询下标
.qsort:
    mov     dword [rsp + 24], 1
.qs_outer:
    mov     r10d, [rsp + 24]
    cmp     r10d, ebx
    jge     .qs_done
    xor     r11d, r11d
.qs_seg:
    mov     r10d, [rsp + 24]
    cmp     r11d, ebx
    jge     .qs_pass
    lea     esi, [r11d + r10d]
    cmp     esi, ebx
    jle     .qs_mid
    mov     esi, ebx
.qs_mid:
    lea     edi, [esi + r10d]
    cmp     edi, ebx
    jle     .qs_right
    mov     edi, ebx
.qs_right:
    mov     edx, r11d
    mov     ebp, esi
    mov     r8d, r11d
.qs_merge:
    cmp     edx, esi
    jge     .qs_copy_j
    cmp     ebp, edi
    jge     .qs_copy_i
    mov     r9, [rsp + 48]
    mov     eax, [r9 + rdx*4]
    mov     ecx, [r9 + rbp*4]

    mov     r9, [rsp + 8]
    mov     r9d, [r9 + rax*4]
    cmp     r9d, 3
    jl      .qs_la_inf
    movsxd  r9, eax
    mov     r9, [r15 + r9*8]
    mov     r10d, [r9 + 8]
    jmp     .qs_la_done
.qs_la_inf:
    mov     r10d, 0x7fffffff
.qs_la_done:
    mov     r9, [rsp + 8]
    mov     r9d, [r9 + rcx*4]
    cmp     r9d, 3
    jl      .qs_lb_inf
    movsxd  r9, ecx
    mov     r9, [r15 + r9*8]
    mov     r11d, [r9 + 8]
    jmp     .qs_lb_done
.qs_lb_inf:
    mov     r11d, 0x7fffffff
.qs_lb_done:
    cmp     r10d, r11d
    jl      .qs_take_i
    jg      .qs_take_j
    cmp     eax, ecx
    jl      .qs_take_i
.qs_take_j:
    mov     r9, [rsp + 56]
    mov     [r9 + r8*4], ecx
    inc     ebp
    jmp     .qs_mnext
.qs_take_i:
    mov     r9, [rsp + 56]
    mov     [r9 + r8*4], eax
    inc     edx
.qs_mnext:
    inc     r8d
    jmp     .qs_merge

.qs_copy_i:
    cmp     edx, esi
    jge     .qs_seg_done
    mov     r9, [rsp + 48]
    mov     eax, [r9 + rdx*4]
    mov     r9, [rsp + 56]
    mov     [r9 + r8*4], eax
    inc     edx
    inc     r8d
    jmp     .qs_copy_i
.qs_copy_j:
    cmp     ebp, edi
    jge     .qs_seg_done
    mov     r9, [rsp + 48]
    mov     eax, [r9 + rbp*4]
    mov     r9, [rsp + 56]
    mov     [r9 + r8*4], eax
    inc     ebp
    inc     r8d
    jmp     .qs_copy_j
.qs_seg_done:
    mov     r11d, edi
    jmp     .qs_seg

.qs_pass:
    mov     r8, [rsp + 48]
    mov     r9, [rsp + 56]
    xor     ecx, ecx
.qs_cp:
    cmp     ecx, ebx
    jge     .qs_cpd
    mov     eax, [r9 + rcx*4]
    mov     [r8 + rcx*4], eax
    inc     ecx
    jmp     .qs_cp
.qs_cpd:
    mov     eax, [rsp + 24]
    shl     eax, 1
    mov     [rsp + 24], eax
    jmp     .qs_outer
.qs_done:

    ; 清空答案数组
    lea     r8, [rel pq_ans]
    xor     ecx, ecx
.ans_clr:
    cmp     ecx, ebx
    jge     .proc
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .ans_clr

.proc:
    xor     r11d, r11d              ; 已加入的边数
    xor     ebp, ebp                ; 排序后查询位置
.qp:
    cmp     ebp, ebx
    jge     .finish

    mov     r8, [rsp + 48]
    movsxd  rax, ebp
    mov     eax, [r8 + rax*4]       ; 原查询下标
    mov     [rsp + 72], eax
    mov     r9, [r15 + rax*8]       ; 查询行
    mov     ecx, [r9]
    mov     edx, [r9 + 4]
    mov     [rsp + 64], ecx         ; u
    mov     [rsp + 68], edx         ; v

    mov     r10, [rsp + 8]
    mov     r10d, [r10 + rax*4]
    cmp     r10d, 3
    jl      .lim_inf
    mov     r10d, [r9 + 8]
    jmp     .lim_ok
.lim_inf:
    mov     r10d, 0x7fffffff
.lim_ok:
    mov     [rsp + 76], r10d

.union_loop:
    cmp     r11d, r14d
    jge     .dispatch
    mov     r8, [rsp + 32]
    movsxd  rax, r11d
    mov     eax, [r8 + rax*4]       ; 原边下标

    mov     r9, [rsp + 0]
    mov     r9d, [r9 + rax*4]
    cmp     r9d, 3
    jl      .ew_zero
    movsxd  r9, eax
    mov     r9, [r13 + r9*8]
    mov     r9d, [r9 + 8]
    jmp     .ew_done
.ew_zero:
    xor     r9d, r9d
.ew_done:
    cmp     r9d, [rsp + 76]
    jg      .dispatch

    movsxd  r9, eax
    mov     r10, [r13 + r9*8]
    mov     ecx, [r10]              ; u
    mov     edx, [r10 + 4]          ; v

    lea     r8, [rel pq_parent]
    lea     r9, [rel pq_size]
    mov     eax, ecx
.find_u:
    mov     r10d, [r8 + rax*4]
    cmp     r10d, eax
    je      .find_u_done
    mov     esi, [r8 + r10*4]
    mov     [r8 + rax*4], esi
    mov     eax, r10d
    jmp     .find_u
.find_u_done:
    mov     edi, eax
    mov     eax, edx
.find_v:
    mov     r10d, [r8 + rax*4]
    cmp     r10d, eax
    je      .find_v_done
    mov     esi, [r8 + r10*4]
    mov     [r8 + rax*4], esi
    mov     eax, r10d
    jmp     .find_v
.find_v_done:
    cmp     edi, eax
    je      .union_next
    mov     ecx, [r9 + rdi*4]
    mov     edx, [r9 + rax*4]
    cmp     ecx, edx
    jl      .attach_i
    mov     [r8 + rax*4], edi
    je      .inc_size
    jmp     .union_next
.attach_i:
    mov     [r8 + rdi*4], eax
    jmp     .union_next
.inc_size:
    add     ecx, edx
    mov     [r9 + rdi*4], ecx
.union_next:
    inc     r11d
    jmp     .union_loop

.dispatch:
    lea     r8, [rel pq_parent]
    mov     eax, [rsp + 64]
.find_du:
    mov     r10d, [r8 + rax*4]
    cmp     r10d, eax
    je      .find_du_done
    mov     esi, [r8 + r10*4]
    mov     [r8 + rax*4], esi
    mov     eax, r10d
    jmp     .find_du
.find_du_done:
    mov     edi, eax
    mov     eax, [rsp + 68]
.find_dv:
    mov     r10d, [r8 + rax*4]
    cmp     r10d, eax
    je      .find_dv_done
    mov     esi, [r8 + r10*4]
    mov     [r8 + rax*4], esi
    mov     eax, r10d
    jmp     .find_dv
.find_dv_done:
    cmp     edi, eax
    jne     .answer_next
    lea     r9, [rel pq_ans]
    mov     ecx, [rsp + 72]
    movsxd  rcx, ecx
    mov     byte [r9 + rcx], 1
.answer_next:
    inc     ebp
    jmp     .qp

.finish:
    mov     rax, [rsp + 16]
    mov     [rax], ebx
    lea     rax, [rel pq_ans]
    add     rsp, 96
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
