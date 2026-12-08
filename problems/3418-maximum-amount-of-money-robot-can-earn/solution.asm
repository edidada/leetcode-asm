; LeetCode 3418. Maximum Amount of Money Robot Can Earn
; int maximumAmount(int **coins, int coinsSize, int *coinsColSize)
; 网格 DP，每格维护使用 0/1/2 次“消除负数”机会时的最大收益：
;   dp[c][t] = max(上方, 左方) + coins[r][c]
; 若当前格为负数且 t > 0，还可以用一次机会，把该格变成 0：
;   dp[c][t] = max(dp[c][t], max(上方, 左方)[t-1])
; 按列滚动更新，每格用 3 个值的临时数组计算。
;
; System V AMD64 ABI: rdi = coins, esi = coinsSize, rdx = coinsColSize

default rel

section .bss
align 4
mm_dp:
    resd 30015                          ; 10005 * 3

section .text
global maximumAmount
maximumAmount:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     r12d, esi                   ; rows
    mov     r13d, dword [rdx]           ; cols
    lea     r14, [rel mm_dp]
    mov     ecx, r13d
    imul    ecx, 3
    xor     eax, eax
.clr:
    test    ecx, ecx
    jle     .clr_done
    dec     ecx
    mov     dword [r14 + rcx * 4], eax
    jmp     .clr
.clr_done:
    ; 起点 (0, 0)
    mov     r8, qword [rdi]
    mov     eax, dword [r8]
    mov     dword [r14], eax
    mov     ecx, eax
    test    ecx, ecx
    jns     .v_pos
    xor     ecx, ecx
.v_pos:
    mov     dword [r14 + 4], ecx
    mov     dword [r14 + 8], ecx
    xor     ebx, ebx                    ; r
.row_loop:
    cmp     ebx, r12d
    jge     .done
    mov     r15, qword [rdi + rbx * 8]
    xor     ebp, ebp
    test    ebx, ebx
    jnz     .col_loop
    mov     ebp, 1
.col_loop:
    cmp     ebp, r13d
    jge     .next_row
    mov     r8d, dword [r15 + rbp * 4]  ; v
    xor     ecx, ecx                    ; t
.t_loop:
    mov     r9d, -1000000000
    test    ebx, ebx
    jz      .no_up
    lea     r10, [rbp + rbp * 2]
    shl     r10, 2
    lea     r10, [r10 + rcx * 4]
    mov     r11d, dword [r14 + r10]
    cmp     r11d, r9d
    jle     .no_up
    mov     r9d, r11d
.no_up:
    test    ebp, ebp
    jz      .no_left
    lea     r10, [rbp + rbp * 2]
    lea     r10, [r10 - 3]
    shl     r10, 2
    lea     r10, [r10 + rcx * 4]
    mov     r11d, dword [r14 + r10]
    cmp     r11d, r9d
    jle     .no_left
    mov     r9d, r11d
.no_left:
    add     r9d, r8d
    mov     dword [rsp + rcx * 4], r9d
    test    r8d, r8d
    jns     .t_next
    test    ecx, ecx
    jz      .t_next
    mov     r9d, -1000000000
    test    ebx, ebx
    jz      .n_no_up
    lea     r10, [rbp + rbp * 2]
    shl     r10, 2
    lea     r11, [rcx - 1]
    lea     r10, [r10 + r11 * 4]
    mov     r11d, dword [r14 + r10]
    cmp     r11d, r9d
    jle     .n_no_up
    mov     r9d, r11d
.n_no_up:
    test    ebp, ebp
    jz      .n_no_left
    lea     r10, [rbp + rbp * 2]
    lea     r10, [r10 - 3]
    shl     r10, 2
    lea     r11, [rcx - 1]
    lea     r10, [r10 + r11 * 4]
    mov     r11d, dword [r14 + r10]
    cmp     r11d, r9d
    jle     .n_no_left
    mov     r9d, r11d
.n_no_left:
    mov     r11d, dword [rsp + rcx * 4]
    cmp     r9d, r11d
    jle     .t_next
    mov     dword [rsp + rcx * 4], r9d
.t_next:
    inc     ecx
    cmp     ecx, 3
    jl      .t_loop
    ; 写回 dp[c]
    lea     r10, [rbp + rbp * 2]
    shl     r10, 2
    mov     rax, qword [rsp]
    mov     qword [r14 + r10], rax
    mov     eax, dword [rsp + 8]
    mov     dword [r14 + r10 + 8], eax
    inc     ebp
    jmp     .col_loop
.next_row:
    inc     ebx
    jmp     .row_loop
.done:
    lea     r10, [r13 + r13 * 2]
    lea     r10, [r10 - 3]
    shl     r10, 2
    mov     eax, dword [r14 + r10]
    mov     ecx, dword [r14 + r10 + 4]
    cmp     ecx, eax
    jle     .a1
    mov     eax, ecx
.a1:
    mov     ecx, dword [r14 + r10 + 8]
    cmp     ecx, eax
    jle     .out
    mov     eax, ecx
.out:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
