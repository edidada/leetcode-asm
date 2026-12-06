; LeetCode 2285. Maximum Total Importance of Roads
; long long maximumImportance(int n, int **roads, int roadsSize,
;                             int *roadsColSize)
; 一条边 (u, v) 对总重要性的贡献是 imp[u] + imp[v]，
; 所以总贡献等于 sum(degree[i] * imp[i])。
; 为了让乘积最大，应把最大的重要性赋给度数最大的节点。
; 这里先统计度数，再用计数排序从小到大分配 1..n。
;
; System V AMD64 ABI: edi = n, rsi = roads, edx = roadsSize,
;                     rcx = roadsColSize, 返回值 rax

default rel

section .bss
align 4
imp_degree:
    resd 100001
align 4
imp_freq:
    resd 100001

section .text
global maximumImportance
maximumImportance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                   ; n
    mov     r13, rsi                    ; roads
    mov     r14d, edx                   ; roadsSize
    lea     rbx, [rel imp_degree]
    lea     r15, [rel imp_freq]

    xor     ecx, ecx
.clear:
    cmp     ecx, r12d
    jge     .count_edges
    mov     dword [rbx + rcx*4], 0
    mov     dword [r15 + rcx*4], 0
    inc     ecx
    jmp     .clear

.count_edges:
    xor     r8d, r8d
.edge_loop:
    cmp     r8d, r14d
    jge     .build_freq
    mov     rax, qword [r13 + r8*8]
    mov     ecx, dword [rax]
    mov     edx, dword [rax + 4]
    inc     dword [rbx + rcx*4]
    inc     dword [rbx + rdx*4]
    inc     r8d
    jmp     .edge_loop

.build_freq:
    xor     ecx, ecx
.freq_loop:
    cmp     ecx, r12d
    jge     .sum_init
    mov     eax, dword [rbx + rcx*4]
    inc     dword [r15 + rax*4]
    inc     ecx
    jmp     .freq_loop

.sum_init:
    xor     r9, r9                      ; total
    mov     r10d, 1                     ; 当前分配的重要性
    xor     ecx, ecx                    ; 度数 d
.sum_loop:
    cmp     ecx, r12d
    jge     .done
    mov     r11d, dword [r15 + rcx*4]   ; 度数为 d 的节点数
.next_node:
    test    r11d, r11d
    jz      .next_degree
    movsxd  rax, ecx
    imul    rax, r10
    add     r9, rax
    inc     r10d
    dec     r11d
    jmp     .next_node

.next_degree:
    inc     ecx
    jmp     .sum_loop

.done:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
