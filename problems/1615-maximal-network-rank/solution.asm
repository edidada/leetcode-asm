; LeetCode 1615. Maximal Network Rank
; int maximalNetworkRank(int n, int **roads, int roadsSize, int *roadsColSize)
; rank(a,b) = deg[a] + deg[b] - (a、b 之间是否有边)
; 统计度数并建立邻接矩阵，枚举所有点对取最大值。
;
; System V AMD64 ABI: rdi = n, rsi = roads, edx = roadsSize, rcx = roadsColSize

default rel

section .bss
align 4
mnr_deg:
    resd 128
mnr_adj:
    resb 128 * 128

section .text
global maximalNetworkRank
maximalNetworkRank:
    mov     r10d, edi               ; n
    mov     r11, rsi                ; roads
    mov     r8d, edx                ; roadsSize
    push    rbx
    lea     r9, [rel mnr_deg]
    lea     rbx, [rel mnr_adj]

    ; 清零度数与邻接矩阵
    mov     rdi, r9
    xor     eax, eax
    mov     ecx, 128
    rep stosd
    mov     rdi, rbx
    mov     ecx, 4096
    rep stosd

    xor     ecx, ecx
.build:
    cmp     ecx, r8d
    jge     .compute
    mov     rdx, [r11 + rcx*8]      ; 一条边 [a, b]
    mov     eax, [rdx]              ; a
    mov     edx, [rdx + 4]          ; b

    inc     dword [r9 + rax*4]
    inc     dword [r9 + rdx*4]

    mov     esi, eax
    shl     esi, 7
    add     esi, edx
    mov     byte [rbx + rsi], 1
    mov     esi, edx
    shl     esi, 7
    add     esi, eax
    mov     byte [rbx + rsi], 1

    inc     ecx
    jmp     .build

.compute:
    xor     esi, esi                ; best = 0
    xor     ecx, ecx                ; a
.outer:
    cmp     ecx, r10d
    jge     .done
    lea     edx, [rcx + 1]          ; b
.inner:
    cmp     edx, r10d
    jge     .next_a
    mov     eax, [r9 + rcx*4]
    add     eax, [r9 + rdx*4]

    mov     edi, ecx
    shl     edi, 7
    add     edi, edx
    movzx   edi, byte [rbx + rdi]
    sub     eax, edi

    cmp     eax, esi
    jle     .skip
    mov     esi, eax
.skip:
    inc     edx
    jmp     .inner
.next_a:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, esi
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
