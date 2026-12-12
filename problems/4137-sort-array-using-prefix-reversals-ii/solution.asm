; LeetCode 4137. Sort Array Using Prefix Reversals II
; int sortArray(int *nums, int n, int *pre, int preSize, int *cost, int costSize)
;
; n <= 8，状态数最多 8! = 40320，直接对「排列」跑 Dijkstra：
;   状态用字典序排名（Lehmer code）编码成 0..n!-1；
;   每个状态按 pre 里给出的前缀长度做反转，边权为 cost。
; 堆里存 64 位打包键 (dist << 17) | rank，rank < 40320 < 2^17。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = pre, ecx = preSize,
;                     r8 = cost, r9 = costSize

default rel

%define MAXN 8
%define MAXST 40320
%define HEAPCAP 400000
%define INF 0x3fffffffffffffff

section .bss
align 8
fact: resq 16
dist: resq MAXST
heap: resq HEAPCAP
pb:   resb 16
qb:   resb 16
av:   resb 16

section .text

; long long enc_perm(const unsigned char *p, int n) —— 排列的字典序排名
enc_perm:
    xor     eax, eax                ; rank
    xor     r8d, r8d                ; i
.ei:
    cmp     r8d, esi
    jge     .edone
    movsxd  r9, r8d
    movzx   r10d, byte [rdi + r9]   ; p[i]
    xor     r11d, r11d              ; cnt
    mov     ecx, r8d
    inc     ecx                     ; j = i+1
.ej:
    cmp     ecx, esi
    jge     .ejd
    movsxd  rdx, ecx
    movzx   edx, byte [rdi + rdx]
    cmp     edx, r10d
    jge     .ejn
    inc     r11d
.ejn:
    inc     ecx
    jmp     .ej
.ejd:
    mov     edx, esi
    dec     edx
    sub     edx, r8d                ; n-1-i
    movsxd  rdx, edx
    lea     rcx, [rel fact]
    mov     rcx, qword [rcx + rdx*8]
    imul    r11, rcx
    add     rax, r11
    inc     r8d
    jmp     .ei
.edone:
    ret

; void dec_perm(int rank, int n, unsigned char *out)
dec_perm:
    mov     r8d, edi                ; rank
    lea     rdi, [rel av]
    mov     r9, rdx                 ; out
    xor     ecx, ecx
.di:
    cmp     ecx, esi
    jge     .did
    movsxd  rax, ecx
    mov     byte [rdi + rax], cl
    inc     ecx
    jmp     .di
.did:
    xor     r10d, r10d              ; i
.dl:
    cmp     r10d, esi
    jge     .ddone
    mov     eax, esi
    dec     eax
    sub     eax, r10d
    movsxd  rax, eax
    lea     rcx, [rel fact]
    mov     rcx, qword [rcx + rax*8]    ; f
    mov     rax, r8
    xor     edx, edx
    div     rcx                     ; rax = idx, rdx = 余数
    mov     r8, rdx
    mov     r11, rax                ; idx
    xor     ecx, ecx                ; pos
    xor     eax, eax                ; 已跳过的可用元素数
.dsel:
    cmp     ecx, esi
    jge     .ddone
    movsxd  rdx, ecx
    movzx   edx, byte [rdi + rdx]
    cmp     edx, 255
    je      .dskip
    cmp     rax, r11
    je      .dtake
    inc     eax
.dskip:
    inc     ecx
    jmp     .dsel
.dtake:
    mov     byte [rdi + rcx], 255
    movsxd  rax, r10d
    mov     byte [r9 + rax], dl
    inc     r10d
    jmp     .dl
.ddone:
    ret

; void rev_prefix(const unsigned char *src, unsigned char *dst, int n, int len)
rev_prefix:
    xor     eax, eax
.rp1:
    cmp     eax, ecx
    jge     .rp1d
    movsxd  r8, eax
    mov     r9d, ecx
    dec     r9d
    sub     r9d, eax
    movsxd  r9, r9d
    movzx   r10d, byte [rdi + r9]
    mov     byte [rsi + r8], r10b
    inc     eax
    jmp     .rp1
.rp1d:
.rp2:
    cmp     eax, edx
    jge     .rp2d
    movsxd  r8, eax
    movzx   r10d, byte [rdi + r8]
    mov     byte [rsi + r8], r10b
    inc     eax
    jmp     .rp2
.rp2d:
    ret

; void heap_push(u64 key)  —— key 在 r8，堆尾在 r14d，堆基址在 r15
heap_push:
    mov     eax, r14d
    mov     qword [r15 + rax*8], r8
    inc     r14d
.su:
    cmp     eax, 0
    jle     .sud
    mov     ecx, eax
    dec     ecx
    shr     ecx, 1
    mov     rdx, qword [r15 + rcx*8]
    mov     r9, qword [r15 + rax*8]
    cmp     r9, rdx
    jge     .sud
    mov     qword [r15 + rcx*8], r9
    mov     qword [r15 + rax*8], rdx
    mov     eax, ecx
    jmp     .su
.sud:
    ret

; u64 heap_pop() —— 返回堆顶，堆尾在 r14d，堆基址在 r15
heap_pop:
    mov     rax, qword [r15]
    dec     r14d
    mov     rdx, qword [r15 + r14*8]
    mov     qword [r15], rdx
    xor     ecx, ecx
.sd:
    lea     r8d, [rcx + rcx + 1]
    cmp     r8d, r14d
    jge     .sdd
    mov     r9d, r8d
    lea     r10d, [r8 + 1]
    cmp     r10d, r14d
    jge     .chosen
    mov     r11, qword [r15 + r10*8]
    mov     rdx, qword [r15 + r9*8]
    cmp     r11, rdx
    jge     .chosen
    mov     r9d, r10d
.chosen:
    mov     rdx, qword [r15 + r9*8]
    mov     r11, qword [r15 + rcx*8]
    cmp     rdx, r11
    jge     .sdd
    mov     qword [r15 + rcx*8], rdx
    mov     qword [r15 + r9*8], r11
    mov     ecx, r9d
    jmp     .sd
.sdd:
    ret

global sortArray
sortArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     [rsp + 24], rdi         ; nums
    mov     r12d, esi               ; n
    mov     rbx, rdx                ; pre
    mov     r13d, ecx               ; preSize
    mov     rbp, r8                 ; cost

    ; 阶乘表
    lea     rax, [rel fact]
    mov     qword [rax], 1
    mov     ecx, 1
.fact:
    cmp     ecx, r12d
    jg      .fact_done
    mov     rdx, qword [rax + rcx*8 - 8]
    imul    rdx, rcx
    mov     qword [rax + rcx*8], rdx
    inc     ecx
    jmp     .fact
.fact_done:

    ; dist 全置 INF
    lea     rdi, [rel dist]
    mov     rax, INF
    mov     rcx, MAXST
    rep stosq

    ; 起点排名
    mov     rdi, [rsp + 24]
    mov     esi, r12d
    call    enc_perm

    lea     r10, [rel dist]
    mov     qword [r10 + rax*8], 0
    mov     r8, rax                 ; key = 0<<17 | start
    lea     r15, [rel heap]
    xor     r14d, r14d
    call    heap_push

.main:
    cmp     r14d, 0
    je      .none
    call    heap_pop
    mov     r8, rax
    shr     r8, 17                  ; d
    mov     r9, rax
    and     r9, 0x1ffff             ; 状态
    mov     [rsp], r8
    mov     [rsp + 8], r9

    lea     r10, [rel dist]
    mov     rax, qword [r10 + r9*8]
    cmp     r8, rax
    jg      .main                   ; 过期条目

    test    r9, r9
    jz      .found                  ; 0 号状态就是升序排列

    mov     edi, r9d
    mov     esi, r12d
    lea     rdx, [rel pb]
    call    dec_perm

    mov     dword [rsp + 16], 0
.ops:
    mov     eax, [rsp + 16]
    cmp     eax, r13d
    jge     .main
    movsxd  rcx, eax
    mov     ecx, dword [rbx + rcx*4]    ; len = pre[j]

    lea     rdi, [rel pb]
    lea     rsi, [rel qb]
    mov     edx, r12d
    call    rev_prefix

    lea     rdi, [rel qb]
    mov     esi, r12d
    call    enc_perm                ; rax = 新状态

    mov     r9, rax
    mov     eax, [rsp + 16]
    movsxd  rcx, eax
    movsxd  rcx, dword [rbp + rcx*4]    ; cost[j]
    mov     r8, [rsp]
    add     r8, rcx                 ; nd

    lea     r10, [rel dist]
    mov     rdx, qword [r10 + r9*8]
    cmp     r8, rdx
    jge     .op_next
    mov     qword [r10 + r9*8], r8
    mov     r11, r8
    shl     r11, 17
    or      r11, r9
    mov     r8, r11
    call    heap_push

.op_next:
    inc     dword [rsp + 16]
    jmp     .ops

.found:
    mov     eax, dword [rsp]
    jmp     .ret
.none:
    mov     eax, -1
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
