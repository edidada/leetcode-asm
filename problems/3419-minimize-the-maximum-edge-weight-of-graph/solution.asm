; LeetCode 3419. Minimize the Maximum Edge Weight of Graph
; int minMaxWeight(int n, int **edges, int edgesSize, int *edgesColSize,
;                  int threshold)
; 目标等价于：在反图中节点 0 能到达所有节点（原图中所有节点都能到 0）。
; 把边按权值升序排序，二分“允许使用前多少个权值前缀（按排序下标）”，
; 判定时只在反图里保留下标不超过 limit 的边，从 0 出发 BFS 计数。
; 只需一条出边即可让一个节点到达 0，因此 threshold >= 1 不构成额外限制。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, r8d = threshold

default rel

section .bss
align 8
mmg_keys:
    resq 100005
mmg_src:
    resd 100005
mmg_dst:
    resd 100005
mmg_head:
    resd 100005
mmg_next:
    resd 100005
mmg_to:
    resd 100005
mmg_eidx:
    resd 100005
mmg_vis:
    resb 100005
mmg_queue:
    resd 100005

section .text
global minMaxWeight
minMaxWeight:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi                   ; n
    mov     r13, rsi                    ; edges
    mov     r14d, edx                   ; m
    xor     ebx, ebx
.build:
    cmp     ebx, r14d
    jge     .built
    mov     rax, qword [r13 + rbx * 8]
    mov     ecx, dword [rax]            ; u
    mov     edx, dword [rax + 4]        ; v
    mov     esi, dword [rax + 8]        ; w
    lea     r9, [rel mmg_src]
    mov     dword [r9 + rbx * 4], ecx
    lea     r9, [rel mmg_dst]
    mov     dword [r9 + rbx * 4], edx
    mov     r10, rsi
    shl     r10, 20                     ; w 左移 20 位，低 20 位放下标
    or      r10, rbx
    lea     r9, [rel mmg_keys]
    mov     qword [r9 + rbx * 8], r10
    inc     ebx
    jmp     .build
.built:
    lea     rdi, [rel mmg_keys]
    mov     esi, r14d
    call    hs64
    lea     r9, [rel mmg_head]
    xor     ecx, ecx
.ih:
    cmp     ecx, r12d
    jge     .ih_done
    mov     dword [r9 + rcx * 4], -1
    inc     ecx
    jmp     .ih
.ih_done:
    xor     ebx, ebx                    ; 排序后的位置
    xor     r15d, r15d                  ; 邻接表条目数
.csr:
    cmp     ebx, r14d
    jge     .csr_done
    lea     r9, [rel mmg_keys]
    mov     rax, qword [r9 + rbx * 8]
    mov     ecx, eax
    and     ecx, 0xfffff                ; 原始边下标
    lea     r9, [rel mmg_dst]
    mov     edx, dword [r9 + rcx * 4]   ; v：反向边的起点
    lea     r9, [rel mmg_src]
    mov     esi, dword [r9 + rcx * 4]   ; u：反向边的终点
    lea     r10, [rel mmg_head]
    mov     r11d, dword [r10 + rdx * 4]
    lea     r9, [rel mmg_next]
    mov     dword [r9 + r15 * 4], r11d
    mov     dword [r10 + rdx * 4], r15d
    lea     r9, [rel mmg_to]
    mov     dword [r9 + r15 * 4], esi
    lea     r9, [rel mmg_eidx]
    mov     dword [r9 + r15 * 4], ebx
    inc     r15d
    inc     ebx
    jmp     .csr
.csr_done:
    mov     edi, r14d
    dec     edi
    call    mmg_check
    cmp     eax, r12d
    jne     .impossible
    xor     ebx, ebx                    ; lo
    mov     ebp, r14d
    dec     ebp                         ; hi
.bs:
    cmp     ebx, ebp
    jge     .bs_done
    lea     r15d, [rbx + rbp]
    sar     r15d, 1
    mov     edi, r15d
    call    mmg_check
    cmp     eax, r12d
    jne     .bs_lo
    mov     ebp, r15d
    jmp     .bs
.bs_lo:
    lea     ebx, [r15 + 1]
    jmp     .bs
.bs_done:
    lea     r9, [rel mmg_keys]
    mov     rax, qword [r9 + rbx * 8]
    shr     rax, 20
    jmp     .out
.impossible:
    mov     eax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; edi = 排序前缀下标限制；返回 eax = 反图中从 0 可达的节点数
mmg_check:
    push    rbx
    push    rbp
    lea     rbp, [rel mmg_head]
    lea     rbx, [rel mmg_next]
    lea     r8, [rel mmg_vis]
    xor     ecx, ecx
.cv:
    cmp     ecx, r12d
    jge     .cv_done
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .cv
.cv_done:
    lea     r9, [rel mmg_queue]
    mov     dword [r9], 0
    mov     byte [r8], 1
    mov     r10d, 0                     ; 队列头
    mov     r11d, 1                     ; 队列尾
    mov     eax, 1                      ; 已访问节点数
.bfs:
    cmp     r10d, r11d
    jge     .bfs_done
    mov     ecx, dword [r9 + r10 * 4]
    inc     r10d
    mov     edx, dword [rbp + rcx * 4]
.adj:
    cmp     edx, -1
    je      .bfs
    lea     rsi, [rel mmg_eidx]
    mov     esi, dword [rsi + rdx * 4]
    cmp     esi, edi
    jg      .adj_next
    lea     rsi, [rel mmg_to]
    mov     esi, dword [rsi + rdx * 4]
    cmp     byte [r8 + rsi], 0
    jne     .adj_next
    mov     byte [r8 + rsi], 1
    mov     dword [r9 + r11 * 4], esi
    inc     r11d
    inc     eax
.adj_next:
    mov     edx, dword [rbx + rdx * 4]
    jmp     .adj
.bfs_done:
    pop     rbp
    pop     rbx
    ret

; hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    push    rbx
    mov     r11d, esi
    cmp     r11d, 2
    jl      .hdone
    mov     ebx, r11d
    sar     ebx, 1
    dec     ebx
.hbuild:
    js      .hext_start
    mov     r9d, ebx
    mov     r10d, r11d
    call    hs64_sift
    dec     ebx
    jmp     .hbuild
.hext_start:
    mov     ebx, r11d
    dec     ebx
.hext:
    test    ebx, ebx
    jle     .hdone
    mov     rax, qword [rdi]
    mov     rcx, qword [rdi + rbx * 8]
    mov     qword [rdi], rcx
    mov     qword [rdi + rbx * 8], rax
    xor     r9d, r9d
    mov     r10d, ebx
    call    hs64_sift
    dec     ebx
    jmp     .hext
.hdone:
    pop     rbx
    ret

; rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.sloop:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .sret
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .schild
    mov     rcx, qword [rdi + rax * 8]
    mov     rsi, qword [rdi + rdx * 8]
    cmp     rsi, rcx
    jle     .schild
    mov     eax, edx
.schild:
    mov     rcx, qword [rdi + rax * 8]
    mov     rdx, qword [rdi + r9 * 8]
    cmp     rcx, rdx
    jle     .sret
    mov     qword [rdi + r9 * 8], rcx
    mov     qword [rdi + rax * 8], rdx
    mov     r9d, eax
    jmp     .sloop
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
