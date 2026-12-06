; LeetCode 1722. Minimize Hamming Distance After Swap Operations
; int minimumHammingDistance(int *source, int sourceSize, int *target,
;                            int targetSize, int **allowedSwaps,
;                            int allowedSwapsSize, int *allowedSwapsColSize)
; 可交换的下标构成连通分量；同一分量内 source 的值可以任意重排。
; 对每个分量统计 source 与 target 的值，尽量配对，剩余即为不匹配数。
;
; System V AMD64 ABI:
;   rdi = source, esi = sourceSize, rdx = target, rcx = targetSize,
;   r8 = allowedSwaps, r9 = allowedSwapsSize, [rsp+8] = allowedSwapsColSize

default rel

section .bss
align 4
hd_parent:
    resd 100005
hd_head:
    resd 100005
hd_next:
    resd 100005
hd_rank:
    resd 100005
hd_cnt:
    resd 100005
hd_stamp:
    resd 100005

section .text
; 并查集查找（路径减半），r8 = parent 基址，edi = 节点
dsu_find:
    mov     eax, edi
.loop:
    mov     edx, [r8 + rax*4]
    cmp     edx, eax
    je      .done
    mov     edx, [r8 + rdx*4]       ; 祖父节点
    mov     [r8 + rax*4], edx
    mov     eax, edx
    jmp     .loop
.done:
    ret

global minimumHammingDistance
minimumHammingDistance:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; source
    mov     r13, rdx                ; target
    mov     r14d, esi               ; n
    mov     r15, r8                 ; allowedSwaps
    mov     ebx, r9d                ; allowedSwapsSize

    lea     r8, [rel hd_parent]
    lea     r9, [rel hd_head]
    lea     r10, [rel hd_next]
    lea     rsi, [rel hd_rank]

    ; 清零时间戳数组，避免上次调用的数据影响本次统计
    lea     rdi, [rel hd_stamp]
    xor     eax, eax
    mov     ecx, 100005
    rep stosd

    xor     ecx, ecx
.init:
    cmp     ecx, r14d
    jge     .unions
    mov     [r8 + rcx*4], ecx
    mov     dword [r9 + rcx*4], -1
    mov     dword [rsi + rcx*4], 0
    inc     ecx
    jmp     .init

.unions:
    xor     ecx, ecx
.union_loop:
    cmp     ecx, ebx
    jge     .group
    mov     rdx, [r15 + rcx*8]
    mov     edi, [rdx]
    call    dsu_find
    mov     r11d, eax               ; root a
    mov     rdx, [r15 + rcx*8]
    mov     edi, [rdx + 4]
    call    dsu_find
    cmp     r11d, eax
    je      .union_next

    mov     edx, [rsi + r11*4]      ; rank[a]
    cmp     edx, [rsi + rax*4]
    jge     .attach
    mov     [r8 + r11*4], eax       ; a 挂到 b
    jmp     .union_next
.attach:
    mov     [r8 + rax*4], r11d      ; b 挂到 a
    jne     .union_next
    inc     dword [rsi + r11*4]
.union_next:
    inc     ecx
    jmp     .union_loop

.group:
    xor     ecx, ecx
.group_loop:
    cmp     ecx, r14d
    jge     .components
    mov     edi, ecx
    call    dsu_find
    mov     edx, [r9 + rax*4]       ; head[root]
    mov     [r10 + rcx*4], edx
    mov     [r9 + rax*4], ecx
    inc     ecx
    jmp     .group_loop

.components:
    xor     ebp, ebp                ; 答案
    lea     r8, [rel hd_head]
    lea     r9, [rel hd_next]
    lea     r10, [rel hd_cnt]
    lea     r11, [rel hd_stamp]
    xor     ecx, ecx                ; 分量根
.comp_loop:
    cmp     ecx, r14d
    jge     .done
    mov     eax, [r8 + rcx*4]
    cmp     eax, -1
    je      .next_comp

    lea     ebx, [rcx + 1]          ; 用 root+1 作为时间戳
    mov     edi, eax                ; 链表头
    xor     esi, esi                ; 匹配数
    xor     r15d, r15d              ; 分量大小

.src_loop:
    cmp     edi, -1
    je      .target_start
    inc     r15d
    mov     eax, [r12 + rdi*4]
    cmp     dword [r11 + rax*4], ebx
    je      .src_seen
    mov     dword [r11 + rax*4], ebx
    mov     dword [r10 + rax*4], 0
.src_seen:
    inc     dword [r10 + rax*4]
    mov     edi, [r9 + rdi*4]
    jmp     .src_loop

.target_start:
    mov     edi, [r8 + rcx*4]
.target_loop:
    cmp     edi, -1
    je      .target_done
    mov     eax, [r13 + rdi*4]
    cmp     dword [r11 + rax*4], ebx
    jne     .target_next
    cmp     dword [r10 + rax*4], 0
    jle     .target_next
    dec     dword [r10 + rax*4]
    inc     esi
.target_next:
    mov     edi, [r9 + rdi*4]
    jmp     .target_loop

.target_done:
    sub     r15d, esi
    add     ebp, r15d
.next_comp:
    inc     ecx
    jmp     .comp_loop

.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
