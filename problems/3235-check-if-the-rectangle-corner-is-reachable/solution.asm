; LeetCode 3235. Check if the Rectangle Corner Is Reachable
; bool canReachCorner(int X, int Y, int **circles, int circlesSize, int *circlesColSize)
; 两个角 (0,0) 与 (X,Y) 被圆盘隔开，当且仅当存在一条由相交圆盘组成的
; “屏障链”，连接边界弧 left+top 与 right+bottom。用并查集：
;   - 两个虚拟节点：n 表示 left/top，n+1 表示 right/bottom；
;   - 圆与 left/top 相交则并入 n，与 right/bottom 相交则并入 n+1；
;   - 圆心距 <= 半径和时合并两个圆；
;   - 最后若两个虚拟节点同属一个集合则不可达。
;
; System V AMD64 ABI: edi = X, esi = Y, rdx = circles, ecx = circlesSize

default rel

section .bss
align 4
uf_parent:
    resd 1005
uf_rank:
    resd 1005

section .text
global canReachCorner
canReachCorner:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, edi               ; X
    mov     r13d, esi               ; Y
    mov     r14, rdx                ; circles
    mov     r15d, ecx               ; n

    ; 初始化并查集 0 .. n+1
    mov     eax, r15d
    add     eax, 2
    xor     ecx, ecx
    lea     r8, [rel uf_parent]
    lea     r9, [rel uf_rank]
.init:
    cmp     ecx, eax
    jge     .init_done
    mov     dword [r8 + rcx*4], ecx
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .init
.init_done:

    ; 两两合并相交/相切的圆
    xor     ebp, ebp                ; i = 0
.pair_i:
    cmp     ebp, r15d
    jge     .pair_done
    mov     dword [rsp], 0          ; j = 0
.pair_j:
    mov     eax, dword [rsp]
    cmp     eax, ebp
    jge     .pair_next
    mov     rbx, [r14 + rbp*8]
    movsxd  rax, dword [rbx]        ; xi
    movsxd  rsi, dword [rbx + 4]    ; yi
    movsxd  rdi, dword [rbx + 8]    ; ri
    mov     r11d, dword [rsp]
    mov     r11, [r14 + r11*8]
    movsxd  rcx, dword [r11]        ; xj
    sub     rax, rcx
    imul    rax, rax
    movsxd  rcx, dword [r11 + 4]    ; yj
    sub     rsi, rcx
    imul    rsi, rsi
    add     rax, rsi                ; 圆心距平方
    movsxd  rcx, dword [r11 + 8]    ; rj
    add     rdi, rcx
    imul    rdi, rdi                ; 半径和平方
    cmp     rax, rdi
    jg      .pair_no
    mov     edi, ebp
    mov     esi, dword [rsp]
    call    uf_union
.pair_no:
    inc     dword [rsp]
    jmp     .pair_j
.pair_next:
    inc     ebp
    jmp     .pair_i
.pair_done:

    ; 与边界弧相连的圆
    xor     ebp, ebp
.bound:
    cmp     ebp, r15d
    jge     .bound_done
    mov     rbx, [r14 + rbp*8]
    movsxd  r8, dword [rbx]         ; x
    movsxd  r9, dword [rbx + 4]     ; y
    movsxd  r10, dword [rbx + 8]    ; r

    ; left + top: x - r <= 0 || y + r >= Y
    xor     ecx, ecx
    mov     rax, r8
    sub     rax, r10
    test    rax, rax
    jle     .start_true
    mov     rax, r9
    add     rax, r10
    movsxd  rdx, r13d
    cmp     rax, rdx
    jl      .start_false
.start_true:
    mov     ecx, 1
.start_false:
    mov     dword [rsp + 8], ecx

    ; right + bottom: x + r >= X || y - r <= 0
    xor     ecx, ecx
    mov     rax, r8
    add     rax, r10
    movsxd  rdx, r12d
    cmp     rax, rdx
    jge     .end_true
    mov     rax, r9
    sub     rax, r10
    test    rax, rax
    jg      .end_false
.end_true:
    mov     ecx, 1
.end_false:
    mov     dword [rsp + 12], ecx

    cmp     dword [rsp + 8], 0
    je      .no_start
    mov     edi, ebp
    mov     esi, r15d
    call    uf_union
.no_start:
    cmp     dword [rsp + 12], 0
    je      .no_end
    mov     edi, ebp
    mov     esi, r15d
    inc     esi
    call    uf_union
.no_end:
    inc     ebp
    jmp     .bound
.bound_done:

    mov     edi, r15d
    call    uf_find
    mov     r10d, eax
    mov     edi, r15d
    inc     edi
    call    uf_find
    xor     ecx, ecx
    cmp     r10d, eax
    setne   cl
    mov     eax, ecx

    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 查找根节点，带路径减半
uf_find:
    lea     r9, [rel uf_parent]
.find_loop:
    mov     eax, dword [r9 + rdi*4]
    cmp     eax, edi
    je      .find_ret
    mov     edx, dword [r9 + rax*4]
    mov     dword [r9 + rdi*4], edx
    mov     edi, eax
    jmp     .find_loop
.find_ret:
    ret

; 按秩合并 edi、esi
uf_union:
    push    rbx
    push    r12
    mov     ebx, edi
    mov     r12d, esi
    mov     edi, ebx
    call    uf_find
    mov     r10d, eax
    mov     edi, r12d
    call    uf_find
    cmp     r10d, eax
    je      .union_done
    lea     r9, [rel uf_rank]
    lea     r8, [rel uf_parent]
    mov     ecx, dword [r9 + r10*4]
    mov     edx, dword [r9 + rax*4]
    cmp     ecx, edx
    jl      .a_smaller
    jg      .b_smaller
    mov     dword [r8 + r10*4], eax
    inc     dword [r9 + rax*4]
    jmp     .union_done
.a_smaller:
    mov     dword [r8 + r10*4], eax
    jmp     .union_done
.b_smaller:
    mov     dword [r8 + rax*4], r10d
.union_done:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
