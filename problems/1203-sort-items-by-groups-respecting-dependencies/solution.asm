; LeetCode 1203. Sort Items by Groups Respecting Dependencies
; int* sortItems(int n, int m, int* group, int groupSize, int** beforeItems,
;                int beforeItemsSize, int* beforeItemsColSize, int* returnSize)
;
; 1) group[i] == -1 的项目各自单独成组；
; 2) 跨组的先后关系提升为「组之间的边」，组内关系保留为「项目之间的边」；
; 3) 先对组做拓扑排序，再按组的顺序，对每组内的项目做拓扑排序并依次输出；
; 4) 任一拓扑排序发现环 -> 返回空数组。

extern malloc

section .bss
align 8
sg_gid:    resd 30005
sg_cntg:   resd 30005
sg_gstart2:resd 30006
sg_gitems: resd 30005
sg_ideg:   resd 30005
sg_istart: resd 30006
sg_ipos:   resd 30005
sg_iadj:   resd 300005
sg_igindeg:resd 30005
sg_gdeg:   resd 30005
sg_gstart: resd 30006
sg_gpos:   resd 30005
sg_gadj:   resd 300005
sg_gindeg: resd 30005
sg_q:      resd 30005
sg_gorder: resd 30005
sg_res:    resd 30005

section .text
global sortItems
sortItems:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     r12d, edi                 ; n
    mov     [rsp + 16], esi           ; m
    mov     [rsp + 8], rdx            ; group
    mov     rbx, r8                   ; beforeItems
    mov     r13, [rsp + 112]          ; beforeItemsColSize
    mov     rax, [rsp + 120]          ; returnSize
    mov     [rsp], rax

    ; ---- 1. 分配组号 ----
    lea     rdi, [rel sg_gid]
    mov     rsi, [rsp + 8]
    xor     ecx, ecx
    mov     r10d, [rsp + 16]
.a1:
    cmp     ecx, r12d
    jge     .a1d
    mov     eax, [rsi + rcx*4]
    cmp     eax, -1
    jne     .a1k
    mov     eax, r10d
    inc     r10d
.a1k:
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .a1
.a1d:
    mov     r14d, r10d                ; G
    mov     [rsp + 24], r14d

    ; ---- 2. 每组包含的项目（计数排序） ----
    lea     rdi, [rel sg_cntg]
    mov     ecx, r14d
    xor     eax, eax
    rep stosd
    lea     rsi, [rel sg_gid]
    lea     rdi, [rel sg_cntg]
    xor     ecx, ecx
.b1:
    cmp     ecx, r12d
    jge     .b1d
    mov     eax, [rsi + rcx*4]
    inc     dword [rdi + rax*4]
    inc     ecx
    jmp     .b1
.b1d:
    lea     rdi, [rel sg_gstart2]
    xor     ecx, ecx
    xor     eax, eax
.p2:
    cmp     ecx, r14d
    jge     .p2d
    mov     [rdi + rcx*4], eax
    lea     rdx, [rel sg_cntg]
    add     eax, [rdx + rcx*4]
    inc     ecx
    jmp     .p2
.p2d:
    mov     [rdi + rcx*4], eax
    ; 游标复位
    lea     rdi, [rel sg_cntg]
    mov     ecx, r14d
    xor     eax, eax
    rep stosd
    lea     rsi, [rel sg_gid]
    lea     rdi, [rel sg_gitems]
    lea     r8, [rel sg_gstart2]
    lea     r9, [rel sg_cntg]
    xor     ecx, ecx
.b2:
    cmp     ecx, r12d
    jge     .b2d
    mov     eax, [rsi + rcx*4]
    mov     edx, [r8 + rax*4]
    add     edx, [r9 + rax*4]
    inc     dword [r9 + rax*4]
    movsxd  rdx, edx
    mov     [rdi + rdx*4], ecx
    inc     ecx
    jmp     .b2
.b2d:

    ; ---- 3. 统计出度 ----
    lea     rdi, [rel sg_ideg]
    mov     ecx, r12d
    xor     eax, eax
    rep stosd
    lea     rdi, [rel sg_gdeg]
    mov     ecx, r14d
    xor     eax, eax
    rep stosd

    lea     r11, [rel sg_gid]
    xor     ebp, ebp                  ; i
.c1:
    cmp     ebp, r12d
    jge     .c1d
    movsxd  rax, ebp
    mov     rsi, [rbx + rax*8]        ; beforeItems[i]
    mov     eax, [r13 + rbp*4]        ; 个数
    mov     [rsp + 32], rax
    xor     r15d, r15d                ; k
.c2:
    cmp     r15d, dword [rsp + 32]
    jge     .c2d
    movsxd  rax, r15d
    mov     eax, [rsi + rax*4]        ; b
    mov     ecx, [r11 + rax*4]        ; gid[b]
    mov     edx, [r11 + rbp*4]        ; gid[i]
    cmp     ecx, edx
    jne     .cross
    lea     rdi, [rel sg_ideg]
    inc     dword [rdi + rax*4]
    jmp     .c2n
.cross:
    lea     rdi, [rel sg_gdeg]
    movsxd  rcx, ecx
    inc     dword [rdi + rcx*4]
.c2n:
    inc     r15d
    jmp     .c2
.c2d:
    inc     ebp
    jmp     .c1
.c1d:

    ; ---- 4. 前缀和 ----
    lea     rdi, [rel sg_istart]
    lea     rsi, [rel sg_ideg]
    xor     ecx, ecx
    xor     eax, eax
.p3:
    cmp     ecx, r12d
    jge     .p3d
    mov     [rdi + rcx*4], eax
    add     eax, [rsi + rcx*4]
    inc     ecx
    jmp     .p3
.p3d:
    mov     [rdi + rcx*4], eax
    lea     rdi, [rel sg_gstart]
    lea     rsi, [rel sg_gdeg]
    xor     ecx, ecx
    xor     eax, eax
.p4:
    cmp     ecx, r14d
    jge     .p4d
    mov     [rdi + rcx*4], eax
    add     eax, [rsi + rcx*4]
    inc     ecx
    jmp     .p4
.p4d:
    mov     [rdi + rcx*4], eax

    ; 游标 = start
    lea     rdi, [rel sg_ipos]
    lea     rsi, [rel sg_istart]
    mov     ecx, r12d
    xor     edx, edx
.q1:
    cmp     edx, ecx
    jge     .q1d
    mov     eax, [rsi + rdx*4]
    mov     [rdi + rdx*4], eax
    inc     edx
    jmp     .q1
.q1d:
    lea     rdi, [rel sg_gpos]
    lea     rsi, [rel sg_gstart]
    mov     ecx, r14d
    xor     edx, edx
.q2:
    cmp     edx, ecx
    jge     .q2d
    mov     eax, [rsi + rdx*4]
    mov     [rdi + rdx*4], eax
    inc     edx
    jmp     .q2
.q2d:
    ; 入度清零
    lea     rdi, [rel sg_igindeg]
    mov     ecx, r12d
    xor     eax, eax
    rep stosd
    lea     rdi, [rel sg_gindeg]
    mov     ecx, r14d
    xor     eax, eax
    rep stosd

    ; ---- 5. 填邻接表 ----
    lea     r11, [rel sg_gid]
    xor     ebp, ebp
.d1:
    cmp     ebp, r12d
    jge     .d1d
    movsxd  rax, ebp
    mov     rsi, [rbx + rax*8]
    mov     eax, [r13 + rbp*4]
    mov     [rsp + 32], rax
    xor     r15d, r15d
.d2:
    cmp     r15d, dword [rsp + 32]
    jge     .d2d
    movsxd  rax, r15d
    mov     eax, [rsi + rax*4]        ; b
    mov     ecx, [r11 + rax*4]        ; gid[b]
    mov     edx, [r11 + rbp*4]        ; gid[i]
    cmp     ecx, edx
    jne     .dcross
    ; 组内：b -> i（邻接表挂在 b 上）
    lea     rdi, [rel sg_ipos]
    mov     r10d, [rdi + rax*4]
    inc     dword [rdi + rax*4]
    lea     rdi, [rel sg_iadj]
    movsxd  r10, r10d
    mov     [rdi + r10*4], ebp
    lea     rdi, [rel sg_igindeg]
    inc     dword [rdi + rbp*4]
    jmp     .d2n
.dcross:
    ; 跨组：gid[b] -> gid[i]（邻接表挂在 gid[b] 上）
    lea     rdi, [rel sg_gpos]
    mov     r10d, [rdi + rcx*4]
    inc     dword [rdi + rcx*4]
    lea     rdi, [rel sg_gadj]
    movsxd  r10, r10d
    mov     [rdi + r10*4], edx
    lea     rdi, [rel sg_gindeg]
    movsxd  rdx, edx
    inc     dword [rdi + rdx*4]
.d2n:
    inc     r15d
    jmp     .d2
.d2d:
    inc     ebp
    jmp     .d1
.d1d:

    ; ---- 6. 组拓扑排序 ----
    lea     rdi, [rel sg_q]
    lea     rsi, [rel sg_gindeg]
    xor     ecx, ecx
    xor     edx, edx                  ; tail
.e1:
    cmp     ecx, r14d
    jge     .e1d
    cmp     dword [rsi + rcx*4], 0
    jne     .e1n
    movsxd  rax, edx
    mov     [rdi + rax*4], ecx
    inc     edx
.e1n:
    inc     ecx
    jmp     .e1
.e1d:
    mov     [rsp + 8], rdx            ; tail（group ptr 已不再需要）
    xor     ebp, ebp                  ; head
    xor     r15d, r15d                ; 已排序组数
    lea     r11, [rel sg_gorder]
.e2:
    cmp     ebp, dword [rsp + 8]
    jge     .e2d
    movsxd  rax, ebp
    lea     rdi, [rel sg_q]
    mov     eax, [rdi + rax*4]        ; g
    movsxd  rcx, r15d
    mov     [r11 + rcx*4], eax
    inc     r15d
    ; 遍历 g 的后继
    lea     rdi, [rel sg_gstart]
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + rax*4 + 4]
.f1:
    cmp     ecx, edx
    jge     .f1d
    lea     rdi, [rel sg_gadj]
    movsxd  rsi, ecx
    mov     esi, [rdi + rsi*4]        ; 后继组
    lea     rdi, [rel sg_gindeg]
    movsxd  rsi, esi
    dec     dword [rdi + rsi*4]
    jne     .f1n
    mov     rdi, [rsp + 8]            ; tail
    lea     r8, [rel sg_q]
    movsxd  rdi, edi
    mov     [r8 + rdi*4], esi
    inc     dword [rsp + 8]
.f1n:
    inc     ecx
    jmp     .f1
.f1d:
    inc     ebp
    jmp     .e2
.e2d:
    cmp     r15d, r14d
    je      .ok
    jmp     .fail
.ok:

    ; ---- 7. 逐组处理组内项目 ----
    xor     ebp, ebp                  ; 组序号
    xor     r12d, r12d                ; 结果长度（n 已不再需要）
.g2:
    cmp     ebp, r15d
    jge     .g2d
    lea     rdi, [rel sg_gorder]
    movsxd  rax, ebp
    mov     eax, [rdi + rax*4]        ; g
    lea     rdi, [rel sg_gstart2]
    mov     ecx, [rdi + rax*4]        ; 起
    mov     edx, [rdi + rax*4 + 4]    ; 止
    mov     [rsp + 32], rcx
    mov     [rsp + 40], rdx
    ; 该组内入度为 0 的项目入队
    xor     r9d, r9d                  ; tail
    lea     r11, [rel sg_q]
.h1:
    cmp     ecx, edx
    jge     .h1d
    lea     rdi, [rel sg_gitems]
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]        ; item
    lea     rdi, [rel sg_igindeg]
    movsxd  rsi, eax
    cmp     dword [rdi + rsi*4], 0
    jne     .h1n
    movsxd  rsi, r9d
    mov     [r11 + rsi*4], eax
    inc     r9d
.h1n:
    inc     ecx
    jmp     .h1
.h1d:
    mov     [rsp + 48], r9            ; tail
    xor     r8d, r8d                  ; head
.h2:
    mov     eax, [rsp + 48]
    cmp     r8d, eax
    jge     .h2d
    movsxd  rax, r8d
    lea     rdi, [rel sg_q]
    mov     eax, [rdi + rax*4]        ; item
    lea     rdi, [rel sg_res]
    movsxd  rsi, r12d
    mov     [rdi + rsi*4], eax
    inc     r12d
    ; 后继
    lea     rdi, [rel sg_istart]
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + rax*4 + 4]
.i1:
    cmp     ecx, edx
    jge     .i1d
    lea     rdi, [rel sg_iadj]
    movsxd  rsi, ecx
    mov     esi, [rdi + rsi*4]
    lea     rdi, [rel sg_igindeg]
    movsxd  rsi, esi
    dec     dword [rdi + rsi*4]
    jne     .i1n
    mov     edi, [rsp + 48]
    lea     r10, [rel sg_q]
    movsxd  rdi, edi
    mov     [r10 + rdi*4], esi
    inc     dword [rsp + 48]
.i1n:
    inc     ecx
    jmp     .i1
.i1d:
    inc     r8d
    jmp     .h2
.h2d:
    ; 组内项目全部排完吗
    mov     eax, [rsp + 40]
    sub     eax, [rsp + 32]
    mov     ecx, [rsp + 48]
    cmp     ecx, eax
    jb      .fail
    inc     ebp
    jmp     .g2
.g2d:

    ; ---- 8. 输出 ----
    mov     edi, r12d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ecx, ecx
.k1:
    cmp     ecx, r12d
    jge     .k1d
    lea     rsi, [rel sg_res]
    movsxd  rdx, ecx
    mov     edx, [rsi + rdx*4]
    movsxd  rsi, ecx
    mov     [rbx + rsi*4], edx
    inc     ecx
    jmp     .k1
.k1d:
    mov     rcx, [rsp]
    mov     [rcx], r12d
    mov     rax, rbx
    jmp     .ret

.fail:
    mov     rcx, [rsp]
    mov     dword [rcx], 0
    mov     edi, 4
    call    malloc wrt ..plt
    jmp     .ret

.ret:
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits