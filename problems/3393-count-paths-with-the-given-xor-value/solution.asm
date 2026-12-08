; LeetCode 3393. Count Paths With the Given XOR Value
; int countPathsWithXorValue(int **grid, int gridSize, int *gridColSize, int k)
; 逐格 DP：dp[c][v] 表示到达当前行第 c 列、路径异或值为 v 的方案数。
; 只允许向右/向下移动，所以按列原地更新：
; 新值 = 上方 dp[c][v ^ val] + 左方 dp[c-1][v ^ val]，对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, ecx = k

default rel

section .bss
align 4
pxy_dp:
    resd 32080                          ; 2005 * 16
pxy_tmp:
    resd 16

section .text
global countPathsWithXorValue
countPathsWithXorValue:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi                   ; rows
    mov     r13d, dword [rdx]           ; cols
    mov     r14d, ecx                   ; k
    lea     r15, [rel pxy_dp]
    cmp     r14d, 16
    jge     .zero                       ; 异或结果一定小于 16

    ; 清空 dp（cols * 16 个 int）
    mov     ecx, r13d
    shl     ecx, 4
    xor     eax, eax
.clr:
    test    ecx, ecx
    jle     .clr_done
    dec     ecx
    mov     dword [r15 + rcx * 4], eax
    jmp     .clr
.clr_done:
    ; 起点 (0, 0)
    mov     r8, qword [rdi]
    mov     edx, dword [r8]
    cmp     edx, 16
    jge     .zero
    mov     eax, 1
    mov     ecx, edx
    mov     dword [r15 + rcx * 4], eax

    xor     ebx, ebx                    ; r = 0
.row:
    cmp     ebx, r12d
    jge     .finish
    mov     r8, qword [rdi + rbx * 8]
    xor     ebp, ebp
    test    ebx, ebx
    jnz     .col
    mov     ebp, 1                      ; 第 0 行从第 1 列开始（起点已处理）
.col:
    cmp     ebp, r13d
    jge     .next_row
    mov     r10d, dword [r8 + rbp * 4]  ; val
    xor     ecx, ecx                    ; v = 0
.tv:
    mov     edx, ecx
    xor     edx, r10d                   ; v ^ val
    and     edx, 15
    xor     eax, eax
    test    ebx, ebx
    jz      .no_up
    mov     r9, rbp
    shl     r9, 6
    lea     r9, [r9 + rdx * 4]
    mov     esi, dword [r15 + r9]
    add     eax, esi
.no_up:
    test    ebp, ebp
    jz      .no_left
    mov     r9, rbp
    shl     r9, 6
    lea     r9, [r9 + rdx * 4]
    mov     esi, dword [r15 + r9 - 64]
    add     eax, esi
.no_left:
    cmp     eax, 1000000007
    jl      .store
    sub     eax, 1000000007
.store:
    lea     r9, [rel pxy_tmp]
    mov     dword [r9 + rcx * 4], eax
    inc     ecx
    cmp     ecx, 16
    jl      .tv
    ; 临时数组写回 dp[c]
    lea     r9, [rel pxy_tmp]
    mov     rcx, rbp
    shl     rcx, 6
    mov     rax, qword [r9]
    mov     qword [r15 + rcx], rax
    mov     rax, qword [r9 + 8]
    mov     qword [r15 + rcx + 8], rax
    mov     rax, qword [r9 + 16]
    mov     qword [r15 + rcx + 16], rax
    mov     rax, qword [r9 + 24]
    mov     qword [r15 + rcx + 24], rax
    mov     rax, qword [r9 + 32]
    mov     qword [r15 + rcx + 32], rax
    mov     rax, qword [r9 + 40]
    mov     qword [r15 + rcx + 40], rax
    mov     rax, qword [r9 + 48]
    mov     qword [r15 + rcx + 48], rax
    mov     rax, qword [r9 + 56]
    mov     qword [r15 + rcx + 56], rax
    inc     ebp
    jmp     .col
.next_row:
    inc     ebx
    jmp     .row
.finish:
    mov     rax, r13
    dec     rax
    shl     rax, 6
    mov     ecx, r14d
    shl     ecx, 2
    add     rax, rcx
    mov     eax, dword [r15 + rax]
    jmp     .out
.zero:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
