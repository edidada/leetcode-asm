; LeetCode 3245. Alternating Groups III
; int *numberOfAlternatingGroups(int *colors, int colorsSize, int **queries,
;                                int queriesSize, int *queriesColSize,
;                                int *returnSize)
; colors 只有 0/1，定义 e[i] = colors[i] ^ colors[(i+1) % n]，表示相邻不同。
; 一个长度为 k 的交替组对应 e 上长度为 k-1 的连续全 1 窗口（环形）。
;
; 用两棵 Fenwick 树维护所有极大 1 段的“长度分布”：
;   - cnt[len]：长度为 len 的段个数；
;   - sum[len]：长度之和。
; 查询长度 L 时，长度 >= L 的段贡献为 sum - (L-1)*cnt。
; 环形的首尾两段需要单独合并处理。更新颜色只会改变两条 e 边，
; 用另一棵 Fenwick 树维护 0 的位置，从而找到相邻的段边界并局部更新。
;
; System V AMD64 ABI: rdi = colors, esi = colorsSize, rdx = queries,
;                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

default rel

section .bss
align 4
col_buf:
    resd 50010
diff_e:
    resd 50010
zero_bit:
    resd 50010
cnt_bit:
    resd 50010
len_bit:
    resd 50010
out_arr:
    resd 50010
bit_n:
    resd 1
tot_cnt:
    resd 1
tot_len:
    resd 1
ztot:
    resd 1

section .text
global numberOfAlternatingGroups
numberOfAlternatingGroups:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     qword [rsp], r9         ; returnSize
    mov     r12, rdi                ; colors
    mov     r13d, esi               ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize

    mov     dword [rel bit_n], r13d

    ; 复制颜色，避免修改输入
    lea     rdi, [rel col_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .copied
    mov     eax, dword [r12 + rcx*4]
    mov     dword [rdi + rcx*4], eax
    inc     ecx
    jmp     .copy
.copied:

    ; e[i] = colors[i] ^ colors[(i+1) % n]
    xor     ecx, ecx
.diff:
    cmp     ecx, r13d
    jge     .diff_done
    mov     eax, ecx
    inc     eax
    cmp     eax, r13d
    jne     .diff_idx
    xor     eax, eax
.diff_idx:
    lea     rdi, [rel col_buf]
    mov     edx, dword [rdi + rcx*4]
    xor     edx, dword [rdi + rax*4]
    lea     rdi, [rel diff_e]
    mov     dword [rdi + rcx*4], edx
    inc     ecx
    jmp     .diff
.diff_done:

    ; 清空三棵 Fenwick 树
    lea     rdi, [rel zero_bit]
    xor     eax, eax
    mov     ecx, r13d
    add     ecx, 2
    rep     stosd
    lea     rdi, [rel cnt_bit]
    xor     eax, eax
    mov     ecx, r13d
    add     ecx, 2
    rep     stosd
    lea     rdi, [rel len_bit]
    xor     eax, eax
    mov     ecx, r13d
    add     ecx, 2
    rep     stosd
    mov     dword [rel tot_cnt], 0
    mov     dword [rel tot_len], 0
    mov     dword [rel ztot], 0

    ; 建立初始的 0 位置与 1 段
    xor     r12d, r12d              ; i
.build:
    cmp     r12d, r13d
    jge     .build_done
    lea     rax, [rel diff_e]
    cmp     dword [rax + r12*4], 0
    jne     .build_run
    lea     rdi, [rel zero_bit]
    mov     esi, r12d
    inc     esi
    mov     edx, 1
    mov     ecx, r13d
    call    bit_add
    inc     dword [rel ztot]
    inc     r12d
    jmp     .build
.build_run:
    mov     r8d, r12d               ; start
.br_scan:
    inc     r12d
    cmp     r12d, r13d
    jge     .br_done
    lea     rax, [rel diff_e]
    cmp     dword [rax + r12*4], 0
    jne     .br_scan
.br_done:
    mov     esi, r12d
    sub     esi, r8d
    mov     edx, 1
    call    run_add
    jmp     .build
.build_done:

    xor     ebx, ebx                ; query index
    xor     ebp, ebp                ; result count
.qloop:
    cmp     ebx, r15d
    jge     .qdone
    mov     rax, [r14 + rbx*8]
    mov     ecx, dword [rax]        ; query type
    cmp     ecx, 1
    je      .qcount

    ; type 2: 更新 colors[index] = color
    mov     r12d, dword [rax + 4]   ; index
    mov     r9d, dword [rax + 8]    ; color
    lea     r10, [rel col_buf]
    cmp     dword [r10 + r12*4], r9d
    je      .qnext
    mov     dword [r10 + r12*4], r9d

    ; 边 index 的新值
    mov     eax, r12d
    inc     eax
    cmp     eax, r13d
    jne     .n1
    xor     eax, eax
.n1:
    mov     edx, dword [r10 + r12*4]
    xor     edx, dword [r10 + rax*4]
    mov     dword [rsp + 8], edx

    ; 边 index-1 的新值
    mov     ecx, r12d
    dec     ecx
    jns     .n2
    mov     ecx, r13d
    dec     ecx
.n2:
    mov     eax, ecx
    inc     eax
    cmp     eax, r13d
    jne     .n3
    xor     eax, eax
.n3:
    mov     edx, dword [r10 + rcx*4]
    xor     edx, dword [r10 + rax*4]
    mov     dword [rsp + 12], edx

    mov     edi, r12d
    mov     esi, dword [rsp + 8]
    call    toggle

    mov     edi, r12d
    dec     edi
    jns     .p2
    mov     edi, r13d
    dec     edi
.p2:
    mov     esi, dword [rsp + 12]
    call    toggle
    jmp     .qnext

.qcount:
    mov     r12d, dword [rax + 4]   ; size
    cmp     r12d, 1
    jne     .qc_not1
    mov     eax, r13d
    jmp     .qc_store
.qc_not1:
    cmp     r12d, r13d
    jle     .qc_le
    xor     eax, eax
    jmp     .qc_store
.qc_le:
    mov     ecx, r12d
    dec     ecx                     ; L = size - 1
    mov     dword [rsp + 16], ecx
    mov     eax, dword [rel ztot]
    test    eax, eax
    jnz     .qc_zero
    mov     eax, r13d               ; 全部相邻不同
    jmp     .qc_store

.qc_zero:
    xor     r9d, r9d                ; pref count
    xor     r10d, r10d              ; pref length
    mov     esi, ecx
    dec     esi                     ; L - 1
    test    esi, esi
    jle     .qc_pref_done
    lea     rdi, [rel cnt_bit]
    call    bit_sum
    mov     r9d, eax
    mov     esi, dword [rsp + 16]
    dec     esi
    lea     rdi, [rel len_bit]
    call    bit_sum
    mov     r10d, eax
.qc_pref_done:
    mov     eax, dword [rel tot_cnt]
    sub     eax, r9d
    movsxd  rax, eax
    mov     edx, dword [rel tot_len]
    sub     edx, r10d
    movsxd  rdx, edx
    mov     ecx, dword [rsp + 16]
    dec     ecx
    movsxd  rcx, ecx
    imul    rax, rcx
    sub     rdx, rax
    mov     qword [rsp + 24], rdx   ; T

    lea     rdi, [rel zero_bit]
    mov     esi, 1
    mov     ecx, dword [rel bit_n]
    call    bit_kth
    dec     eax
    mov     dword [rsp + 20], eax   ; first zero

    mov     esi, dword [rel ztot]
    lea     rdi, [rel zero_bit]
    mov     ecx, dword [rel bit_n]
    call    bit_kth
    dec     eax
    mov     r9d, r13d
    dec     r9d
    sub     r9d, eax                ; B = n-1-last
    mov     r8d, dword [rsp + 20]   ; A = first
    mov     r11, qword [rsp + 24]   ; T
    mov     eax, dword [rsp + 16]   ; L

    xor     edx, edx
    cmp     r8d, eax
    jl      .ca_done
    mov     edx, r8d
    sub     edx, eax
    inc     edx
.ca_done:
    movsxd  rdx, edx
    sub     r11, rdx

    xor     edx, edx
    cmp     r9d, eax
    jl      .cb_done
    mov     edx, r9d
    sub     edx, eax
    inc     edx
.cb_done:
    movsxd  rdx, edx
    sub     r11, rdx

    mov     edx, r8d
    add     edx, r9d
    xor     ecx, ecx
    cmp     edx, eax
    jl      .cm_done
    sub     edx, eax
    inc     edx
    mov     ecx, edx
.cm_done:
    movsxd  rcx, ecx
    add     r11, rcx
    mov     eax, r11d

.qc_store:
    lea     rdi, [rel out_arr]
    mov     dword [rdi + rbp*4], eax
    inc     ebp
.qnext:
    inc     ebx
    jmp     .qloop

.qdone:
    mov     rdi, qword [rsp]
    mov     dword [rdi], ebp
    lea     rax, [rel out_arr]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; ---------------------------------------------------------------
; toggle(p, newbit)：把 e[p] 改成 newbit，并维护三个结构
; edi = p, esi = newbit
; ---------------------------------------------------------------
toggle:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13d, esi
    lea     rax, [rel diff_e]
    cmp     dword [rax + r12*4], r13d
    je      .tg_ret

    lea     rdi, [rel zero_bit]
    mov     esi, r12d
    call    bit_sum
    mov     ebx, eax                ; zc = p 之前的 0 个数
    test    r13d, r13d
    jnz     .tg_to_one

    ; ---- 1 -> 0 ----
    mov     r14d, -1                ; prev zero
    test    ebx, ebx
    jz      .tg_prev1
    lea     rdi, [rel zero_bit]
    mov     esi, ebx
    mov     ecx, dword [rel bit_n]
    call    bit_kth
    lea     r14d, [rax - 1]
.tg_prev1:
    mov     r15d, dword [rel bit_n] ; next zero 默认 n
    mov     eax, dword [rel ztot]
    cmp     ebx, eax
    jge     .tg_next1
    lea     rdi, [rel zero_bit]
    mov     esi, ebx
    inc     esi
    mov     ecx, dword [rel bit_n]
    call    bit_kth
    lea     r15d, [rax - 1]
.tg_next1:
    mov     esi, r15d
    sub     esi, r14d
    dec     esi                     ; 原段长度
    mov     edx, -1
    call    run_add

    mov     esi, r12d
    sub     esi, r14d
    dec     esi                     ; 左半段
    test    esi, esi
    jle     .tg_b1
    mov     edx, 1
    call    run_add
.tg_b1:
    mov     esi, r15d
    sub     esi, r12d
    dec     esi                     ; 右半段
    test    esi, esi
    jle     .tg_set0
    mov     edx, 1
    call    run_add
.tg_set0:
    lea     rax, [rel diff_e]
    mov     dword [rax + r12*4], 0
    lea     rdi, [rel zero_bit]
    mov     esi, r12d
    inc     esi
    mov     edx, 1
    mov     ecx, dword [rel bit_n]
    call    bit_add
    inc     dword [rel ztot]
    jmp     .tg_ret

    ; ---- 0 -> 1 ----
.tg_to_one:
    mov     r14d, -1
    test    ebx, ebx
    jz      .tg_prev2
    lea     rdi, [rel zero_bit]
    mov     esi, ebx
    mov     ecx, dword [rel bit_n]
    call    bit_kth
    lea     r14d, [rax - 1]
.tg_prev2:
    mov     r15d, dword [rel bit_n]
    mov     eax, dword [rel ztot]
    mov     ecx, ebx
    inc     ecx
    cmp     ecx, eax
    jge     .tg_next2
    lea     rdi, [rel zero_bit]
    mov     esi, ebx
    add     esi, 2
    mov     ecx, dword [rel bit_n]
    call    bit_kth
    lea     r15d, [rax - 1]
.tg_next2:
    mov     esi, r12d
    sub     esi, r14d
    dec     esi
    test    esi, esi
    jle     .tg_b2
    mov     edx, -1
    call    run_add
.tg_b2:
    mov     esi, r15d
    sub     esi, r12d
    dec     esi
    test    esi, esi
    jle     .tg_merge
    mov     edx, -1
    call    run_add
.tg_merge:
    mov     esi, r15d
    sub     esi, r14d
    dec     esi
    mov     edx, 1
    call    run_add

    lea     rax, [rel diff_e]
    mov     dword [rax + r12*4], 1
    lea     rdi, [rel zero_bit]
    mov     esi, r12d
    inc     esi
    mov     edx, -1
    mov     ecx, dword [rel bit_n]
    call    bit_add
    dec     dword [rel ztot]
.tg_ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; run_add(R, delta)：把长度 R 的段计数/总长度加上 delta
; esi = R, edx = delta
; ---------------------------------------------------------------
run_add:
    test    esi, esi
    jle     .ra_ret
    push    rbx
    mov     ebx, edx
    lea     rdi, [rel cnt_bit]
    mov     ecx, dword [rel bit_n]
    mov     eax, esi
.ra_cnt:
    cmp     eax, ecx
    jg      .ra_cnt_done
    add     dword [rdi + rax*4], ebx
    mov     r8d, eax
    neg     r8d
    and     r8d, eax
    add     eax, r8d
    jmp     .ra_cnt
.ra_cnt_done:
    mov     r9d, ebx
    imul    r9d, esi
    lea     rdi, [rel len_bit]
    mov     eax, esi
.ra_len:
    cmp     eax, ecx
    jg      .ra_len_done
    add     dword [rdi + rax*4], r9d
    mov     r8d, eax
    neg     r8d
    and     r8d, eax
    add     eax, r8d
    jmp     .ra_len
.ra_len_done:
    add     dword [rel tot_cnt], ebx
    add     dword [rel tot_len], r9d
    pop     rbx
.ra_ret:
    ret

; ---------------------------------------------------------------
; Fenwick 基本操作
; ---------------------------------------------------------------
; bit_add(base=rdi, index=esi, delta=edx, limit=ecx)
bit_add:
    mov     eax, esi
.ba_loop:
    cmp     eax, ecx
    jg      .ba_ret
    add     dword [rdi + rax*4], edx
    mov     r8d, eax
    neg     r8d
    and     r8d, eax
    add     eax, r8d
    jmp     .ba_loop
.ba_ret:
    ret

; bit_sum(base=rdi, index=esi) -> eax
bit_sum:
    xor     eax, eax
.bs_loop:
    test    esi, esi
    jle     .bs_ret
    add     eax, dword [rdi + rsi*4]
    mov     ecx, esi
    neg     ecx
    and     ecx, esi
    sub     esi, ecx
    jmp     .bs_loop
.bs_ret:
    ret

; bit_kth(base=rdi, k=esi, limit=ecx) -> eax (1-based)
bit_kth:
    mov     r10d, ecx
    bsr     r9d, r10d
    mov     ecx, r9d
    mov     r9d, 1
    shl     r9d, cl
    xor     eax, eax
.bk_loop:
    test    r9d, r9d
    jz      .bk_done
    lea     r11d, [rax + r9]
    cmp     r11d, r10d
    jg      .bk_skip
    mov     ecx, dword [rdi + r11*4]
    cmp     ecx, esi
    jae     .bk_skip
    sub     esi, ecx
    mov     eax, r11d
.bk_skip:
    shr     r9d, 1
    jmp     .bk_loop
.bk_done:
    inc     eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
