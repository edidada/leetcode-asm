; LeetCode 3321. Find X-Sum of All K-Long Subarrays II
; int *findXSum(int *nums, int numsSize, int k, int x, int *returnSize)
; 滑动窗口 + 平衡树（Treap）。
;
; 对每个窗口，需要按 (出现次数, 数值) 取前 x 个不同的值并求和。
; 把每个不同的值表示成 key = (freq << 32) | value，用 Treap 维护；
; 每个结点同时维护子树结点数与子树 value*freq 之和，
; 于是可以在 O(log n) 内查询 Top-x 的和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = x, r8 = returnSize

default rel

section .bss
align 8
t3321_key:
    resq 100005
t3321_prio:
    resq 100005
t3321_sm:
    resq 100005
align 4
t3321_lc:
    resd 100005
t3321_rc:
    resd 100005
t3321_sz:
    resd 100005
t3321_vals:
    resd 100005
t3321_rank:
    resd 100005
t3321_cnt:
    resd 100005
t3321_res:
    resd 100005
t3321_root:
    resd 1

section .text
global findXSum
findXSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15d, ecx               ; x
    mov     rbx, r8                 ; returnSize

    ; 清空输出
    lea     rdi, [rel t3321_res]
    xor     eax, eax
    mov     ecx, r13d
    rep stosd

    ; 复制并排序，做坐标压缩
    lea     rdi, [rel t3321_vals]
    mov     rsi, r12
    mov     ecx, r13d
    rep movsd
    lea     rdi, [rel t3321_vals]
    mov     esi, r13d
    call    t3321_sort

    lea     r8, [rel t3321_vals]
    xor     ecx, ecx                ; 读指针
    xor     edx, edx                ; 写指针
.uniq:
    cmp     ecx, r13d
    jge     .uniq_done
    mov     eax, dword [r8 + rcx*4]
    test    edx, edx
    jz      .u_put
    lea     r9d, [rdx - 1]
    cmp     eax, dword [r8 + r9*4]
    je      .u_skip
.u_put:
    mov     dword [r8 + rdx*4], eax
    inc     edx
.u_skip:
    inc     ecx
    jmp     .uniq
.uniq_done:
    mov     ebp, edx                ; d = 不同值个数

    ; 计算每个位置压缩后的 rank
    xor     ecx, ecx
.rank:
    cmp     ecx, r13d
    jge     .init_cnt
    movsxd  rax, dword [r12 + rcx*4]
    xor     esi, esi
    lea     edi, [rbp - 1]
.bs:
    cmp     esi, edi
    jge     .bsf
    lea     r10d, [rsi + rdi]
    shr     r10d, 1
    lea     r11, [rel t3321_vals]
    cmp     eax, dword [r11 + r10*4]
    jle     .bs_left
    lea     esi, [r10 + 1]
    jmp     .bs
.bs_left:
    mov     edi, r10d
    jmp     .bs
.bsf:
    lea     r11, [rel t3321_rank]
    mov     dword [r11 + rcx*4], esi
    inc     ecx
    jmp     .rank

.init_cnt:
    lea     rdi, [rel t3321_cnt]
    mov     ecx, ebp
    xor     eax, eax
    rep stosd

    ; 清空 Treap 数组（0..d）
    lea     ecx, [rbp + 1]
    lea     rdi, [rel t3321_key]
    xor     eax, eax
    rep stosq
    lea     ecx, [rbp + 1]
    lea     rdi, [rel t3321_prio]
    rep stosq
    lea     ecx, [rbp + 1]
    lea     rdi, [rel t3321_sm]
    rep stosq
    lea     ecx, [rbp + 1]
    lea     rdi, [rel t3321_lc]
    rep stosd
    lea     ecx, [rbp + 1]
    lea     rdi, [rel t3321_rc]
    rep stosd
    lea     ecx, [rbp + 1]
    lea     rdi, [rel t3321_sz]
    rep stosd
    mov     dword [rel t3321_root], 0

    ; 加入前 k 个元素
    xor     ebp, ebp
.first:
    cmp     ebp, r14d
    jge     .windows
    lea     r8, [rel t3321_rank]
    mov     edi, dword [r8 + rbp*4]
    call    t3321_add
    inc     ebp
    jmp     .first

.windows:
    mov     eax, r13d
    sub     eax, r14d
    inc     eax
    mov     dword [rbx], eax
    test    eax, eax
    jle     .done
    mov     ebp, eax                ; 窗口数
    xor     r10d, r10d              ; 起点
.winloop:
    cmp     r10d, ebp
    jge     .done
    mov     edi, dword [rel t3321_root]
    mov     esi, r15d
    push    r10
    call    t3321_top
    pop     r10
    lea     r8, [rel t3321_res]
    mov     dword [r8 + r10*4], eax

    mov     eax, r10d
    add     eax, r14d
    cmp     eax, r13d
    jge     .winnext
    lea     r8, [rel t3321_rank]
    mov     edi, dword [r8 + r10*4]
    push    r10
    call    t3321_rem
    pop     r10
    lea     r8, [rel t3321_rank]
    mov     eax, r10d
    add     eax, r14d
    mov     edi, dword [r8 + rax*4]
    push    r10
    call    t3321_add
    pop     r10
.winnext:
    inc     r10d
    jmp     .winloop

.done:
    lea     rax, [rel t3321_res]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3321_update: 重算结点 id 的 size 与 sum
;   edi = 结点编号
; ---------------------------------------------------------------
t3321_update:
    lea     r8, [rel t3321_lc]
    mov     eax, dword [r8 + rdi*4]
    lea     r9, [rel t3321_rc]
    mov     ecx, dword [r9 + rdi*4]
    lea     r10, [rel t3321_sz]
    mov     edx, dword [r10 + rax*4]
    add     edx, dword [r10 + rcx*4]
    inc     edx
    mov     dword [r10 + rdi*4], edx
    lea     r10, [rel t3321_sm]
    mov     rdx, qword [r10 + rax*8]
    add     rdx, qword [r10 + rcx*8]
    lea     r11, [rel t3321_key]
    mov     rsi, qword [r11 + rdi*8]
    mov     r11, rsi
    shr     r11, 32
    mov     esi, esi
    imul    r11, rsi
    add     rdx, r11
    mov     qword [r10 + rdi*8], rdx
    ret

; ---------------------------------------------------------------
; t3321_rotr: 右旋，返回新的子树根
; ---------------------------------------------------------------
t3321_rotr:
    push    rbx
    push    r12
    mov     r12d, edi
    lea     r8, [rel t3321_lc]
    mov     ebx, dword [r8 + r12*4]
    lea     r9, [rel t3321_rc]
    mov     ecx, dword [r9 + rbx*4]
    mov     dword [r8 + r12*4], ecx
    mov     dword [r9 + rbx*4], r12d
    mov     edi, r12d
    call    t3321_update
    mov     edi, ebx
    call    t3321_update
    mov     eax, ebx
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3321_rotl: 左旋，返回新的子树根
; ---------------------------------------------------------------
t3321_rotl:
    push    rbx
    push    r12
    mov     r12d, edi
    lea     r8, [rel t3321_rc]
    mov     ebx, dword [r8 + r12*4]
    lea     r9, [rel t3321_lc]
    mov     ecx, dword [r9 + rbx*4]
    mov     dword [r8 + r12*4], ecx
    mov     dword [r9 + rbx*4], r12d
    mov     edi, r12d
    call    t3321_update
    mov     edi, ebx
    call    t3321_update
    mov     eax, ebx
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3321_ins: 插入结点
;   edi = 子树根, rsi = key, edx = 结点编号, 返回新根
; ---------------------------------------------------------------
t3321_ins:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edx
    mov     r13, rsi
    test    edi, edi
    jz      .new
    mov     ebx, edi
    lea     r8, [rel t3321_key]
    mov     rax, qword [r8 + rbx*8]
    cmp     r13, rax
    jl      .go_left

    lea     r8, [rel t3321_rc]
    mov     edi, dword [r8 + rbx*4]
    mov     rsi, r13
    mov     edx, r12d
    call    t3321_ins
    lea     r8, [rel t3321_rc]
    mov     dword [r8 + rbx*4], eax
    lea     r8, [rel t3321_prio]
    mov     r9, qword [r8 + rax*8]
    mov     r10, qword [r8 + rbx*8]
    cmp     r9, r10
    jbe     .upd
    mov     edi, ebx
    call    t3321_rotl
    mov     ebx, eax
    jmp     .upd

.go_left:
    lea     r8, [rel t3321_lc]
    mov     edi, dword [r8 + rbx*4]
    mov     rsi, r13
    mov     edx, r12d
    call    t3321_ins
    lea     r8, [rel t3321_lc]
    mov     dword [r8 + rbx*4], eax
    lea     r8, [rel t3321_prio]
    mov     r9, qword [r8 + rax*8]
    mov     r10, qword [r8 + rbx*8]
    cmp     r9, r10
    jbe     .upd
    mov     edi, ebx
    call    t3321_rotr
    mov     ebx, eax

.upd:
    mov     edi, ebx
    call    t3321_update
    mov     eax, ebx
    jmp     .out

.new:
    mov     ecx, r12d
    lea     r8, [rel t3321_key]
    mov     qword [r8 + rcx*8], r13
    ; 优先级 = splitmix64(key)
    mov     r10, r13
    mov     rax, 0x9E3779B97F4A7C15
    add     r10, rax
    mov     rax, r10
    shr     rax, 30
    xor     r10, rax
    mov     rax, 0xBF58476D1CE4E5B9
    imul    r10, rax
    mov     rax, r10
    shr     rax, 27
    xor     r10, rax
    mov     rax, 0x94D049BB133111EB
    imul    r10, rax
    mov     rax, r10
    shr     rax, 31
    xor     r10, rax
    lea     r8, [rel t3321_prio]
    mov     qword [r8 + rcx*8], r10
    lea     r8, [rel t3321_lc]
    mov     dword [r8 + rcx*4], 0
    lea     r8, [rel t3321_rc]
    mov     dword [r8 + rcx*4], 0
    lea     r8, [rel t3321_sz]
    mov     dword [r8 + rcx*4], 1
    mov     rax, r13
    mov     rdx, rax
    shr     rdx, 32
    mov     eax, eax
    imul    rdx, rax
    lea     r8, [rel t3321_sm]
    mov     qword [r8 + rcx*8], rdx
    mov     eax, r12d
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3321_era: 删除 key 对应的结点
;   edi = 子树根, rsi = key, 返回新根
; ---------------------------------------------------------------
t3321_era:
    test    edi, edi
    jz      .zero
    push    rbx
    push    r12
    push    r13
    mov     ebx, edi
    mov     r13, rsi
    lea     r8, [rel t3321_key]
    mov     rax, qword [r8 + rbx*8]
    cmp     r13, rax
    jl      .left
    jg      .right

    lea     r8, [rel t3321_lc]
    mov     eax, dword [r8 + rbx*4]
    lea     r9, [rel t3321_rc]
    mov     ecx, dword [r9 + rbx*4]
    test    eax, eax
    jz      .ret_r
    test    ecx, ecx
    jz      .ret_l
    lea     r10, [rel t3321_prio]
    mov     rdx, qword [r10 + rax*8]
    mov     rsi, qword [r10 + rcx*8]
    cmp     rdx, rsi
    jb      .rot_left
    mov     edi, ebx
    call    t3321_rotr
    mov     ebx, eax
    lea     r8, [rel t3321_rc]
    mov     edi, dword [r8 + rbx*4]
    mov     rsi, r13
    call    t3321_era
    lea     r8, [rel t3321_rc]
    mov     dword [r8 + rbx*4], eax
    jmp     .upd
.rot_left:
    mov     edi, ebx
    call    t3321_rotl
    mov     ebx, eax
    lea     r8, [rel t3321_lc]
    mov     edi, dword [r8 + rbx*4]
    mov     rsi, r13
    call    t3321_era
    lea     r8, [rel t3321_lc]
    mov     dword [r8 + rbx*4], eax
.upd:
    mov     edi, ebx
    call    t3321_update
    mov     eax, ebx
    jmp     .out
.ret_l:
    jmp     .out
.ret_r:
    mov     eax, ecx
    jmp     .out
.left:
    lea     r8, [rel t3321_lc]
    mov     edi, dword [r8 + rbx*4]
    mov     rsi, r13
    call    t3321_era
    lea     r8, [rel t3321_lc]
    mov     dword [r8 + rbx*4], eax
    mov     edi, ebx
    call    t3321_update
    mov     eax, ebx
    jmp     .out
.right:
    lea     r8, [rel t3321_rc]
    mov     edi, dword [r8 + rbx*4]
    mov     rsi, r13
    call    t3321_era
    lea     r8, [rel t3321_rc]
    mov     dword [r8 + rbx*4], eax
    mov     edi, ebx
    call    t3321_update
    mov     eax, ebx
    jmp     .out
.zero:
    xor     eax, eax
    ret
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3321_top: 前 x 个结点的 value*freq 之和
;   edi = 根, esi = x, 返回 rax
; ---------------------------------------------------------------
t3321_top:
    xor     eax, eax
    mov     edx, edi
    mov     ecx, esi
.loop:
    test    edx, edx
    jz      .done
    test    ecx, ecx
    jle     .done
    lea     r8, [rel t3321_rc]
    mov     r9d, dword [r8 + rdx*4]
    lea     r10, [rel t3321_sz]
    mov     r11d, dword [r10 + r9*4]
    cmp     ecx, r11d
    jle     .go_right
    lea     r10, [rel t3321_sm]
    add     rax, qword [r10 + r9*8]
    sub     ecx, r11d
    lea     r8, [rel t3321_key]
    mov     r11, qword [r8 + rdx*8]
    mov     rsi, r11
    shr     rsi, 32
    mov     r11d, r11d
    imul    r11, rsi
    add     rax, r11
    dec     ecx
    lea     r8, [rel t3321_lc]
    mov     edx, dword [r8 + rdx*4]
    jmp     .loop
.go_right:
    mov     edx, r9d
    jmp     .loop
.done:
    ret

; ---------------------------------------------------------------
; t3321_add: 让 rank = edi 的计数加一
; ---------------------------------------------------------------
t3321_add:
    push    rbx
    push    r12
    push    r13
    mov     ebx, edi
    lea     r8, [rel t3321_vals]
    mov     r12d, dword [r8 + rbx*4]    ; value
    lea     r9, [rel t3321_cnt]
    mov     r13d, dword [r9 + rbx*4]    ; 旧频率
    test    r13d, r13d
    jz      .norem
    mov     rsi, r13
    shl     rsi, 32
    mov     ecx, r12d
    or      rsi, rcx
    mov     edi, dword [rel t3321_root]
    call    t3321_era
    mov     dword [rel t3321_root], eax
.norem:
    inc     r13d
    lea     r9, [rel t3321_cnt]
    mov     dword [r9 + rbx*4], r13d
    mov     rsi, r13
    shl     rsi, 32
    mov     ecx, r12d
    or      rsi, rcx
    lea     edx, [rbx + 1]
    mov     edi, dword [rel t3321_root]
    call    t3321_ins
    mov     dword [rel t3321_root], eax
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3321_rem: 让 rank = edi 的计数减一
; ---------------------------------------------------------------
t3321_rem:
    push    rbx
    push    r12
    push    r13
    mov     ebx, edi
    lea     r8, [rel t3321_vals]
    mov     r12d, dword [r8 + rbx*4]
    lea     r9, [rel t3321_cnt]
    mov     r13d, dword [r9 + rbx*4]
    mov     rsi, r13
    shl     rsi, 32
    mov     ecx, r12d
    or      rsi, rcx
    mov     edi, dword [rel t3321_root]
    call    t3321_era
    mov     dword [rel t3321_root], eax
    dec     r13d
    lea     r9, [rel t3321_cnt]
    mov     dword [r9 + rbx*4], r13d
    test    r13d, r13d
    jz      .out
    mov     rsi, r13
    shl     rsi, 32
    mov     ecx, r12d
    or      rsi, rcx
    lea     edx, [rbx + 1]
    mov     edi, dword [rel t3321_root]
    call    t3321_ins
    mov     dword [rel t3321_root], eax
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3321_sort: 原地升序堆排序
;   rdi = 数组, esi = 长度
; ---------------------------------------------------------------
t3321_sort:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, r13d
    sar     r14d, 1
    dec     r14d
.build:
    test    r14d, r14d
    js      .build_done
    mov     rdi, r12
    mov     esi, r14d
    mov     edx, r13d
    call    t3321_sift
    dec     r14d
    jmp     .build
.build_done:
    mov     r14d, r13d
    dec     r14d
.extract:
    cmp     r14d, 0
    jle     .done
    mov     eax, dword [r12]
    mov     ecx, dword [r12 + r14*4]
    mov     dword [r12], ecx
    mov     dword [r12 + r14*4], eax
    mov     rdi, r12
    xor     esi, esi
    mov     edx, r14d
    call    t3321_sift
    dec     r14d
    jmp     .extract
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

t3321_sift:
    mov     r8d, esi
.loop:
    lea     r9d, [r8*2 + 1]
    cmp     r9d, edx
    jge     .done
    mov     r10d, r8d
    mov     eax, dword [rdi + r9*4]
    cmp     eax, dword [rdi + r8*4]
    jle     .check_r
    mov     r10d, r9d
.check_r:
    lea     r11d, [r9 + 1]
    cmp     r11d, edx
    jge     .maybe_swap
    mov     eax, dword [rdi + r11*4]
    cmp     eax, dword [rdi + r10*4]
    jle     .maybe_swap
    mov     r10d, r11d
.maybe_swap:
    cmp     r10d, r8d
    je      .done
    mov     eax, dword [rdi + r8*4]
    mov     ecx, dword [rdi + r10*4]
    mov     dword [rdi + r8*4], ecx
    mov     dword [rdi + r10*4], eax
    mov     r8d, r10d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
