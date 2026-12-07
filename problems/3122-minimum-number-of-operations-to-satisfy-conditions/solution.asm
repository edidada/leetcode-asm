; LeetCode 3122. Minimum Number of Operations to Satisfy Conditions
; int minOperationsGridII(int **grid, int gridSize, int *gridColSize)
; 操作后每一列必须变成同一个数字，且相邻两列的数字不同。
; 由于数字只可能是 0..9，对每一列统计各数字出现次数，
; 再做列间 DP：dp[v] 表示当前列取 v 时的最小操作数。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global minOperationsGridII
minOperationsGridII:
    mov     r8d, dword [rdx]        ; n = 列数
    sub     rsp, 128                ; freq[10] / dp[10] / ndp[10]
    xor     r9d, r9d                ; j = 当前列
.col_loop:
    cmp     r9d, r8d
    jge     .done_cols
    xor     eax, eax
.clear_freq:
    cmp     eax, 10
    jge     .freq_done
    mov     dword [rsp + rax*4], 0
    inc     eax
    jmp     .clear_freq
.freq_done:
    xor     r10d, r10d              ; i = 行
.row_loop:
    cmp     r10d, esi
    jge     .rows_done
    mov     rax, qword [rdi + r10*8]
    mov     ecx, dword [rax + r9*4]
    inc     dword [rsp + rcx*4]
    inc     r10d
    jmp     .row_loop
.rows_done:
    test    r9d, r9d
    jnz     .later_col
    ; 第一列：dp[v] = m - freq[v]
    xor     ecx, ecx
.first:
    cmp     ecx, 10
    jge     .next_col
    mov     eax, esi
    sub     eax, dword [rsp + rcx*4]
    mov     dword [rsp + 40 + rcx*4], eax
    inc     ecx
    jmp     .first
.later_col:
    xor     ecx, ecx                ; v = 当前列取值
.by_value:
    cmp     ecx, 10
    jge     .copy_dp
    mov     r11d, 0x7fffffff        ; best = min(dp[u], u != v)
    xor     edx, edx
.scan_u:
    cmp     edx, 10
    jge     .u_done
    cmp     edx, ecx
    je      .u_next
    mov     eax, dword [rsp + 40 + rdx*4]
    cmp     eax, r11d
    jge     .u_next
    mov     r11d, eax
.u_next:
    inc     edx
    jmp     .scan_u
.u_done:
    mov     eax, esi
    sub     eax, dword [rsp + rcx*4]
    add     eax, r11d
    mov     dword [rsp + 80 + rcx*4], eax
    inc     ecx
    jmp     .by_value
.copy_dp:
    xor     ecx, ecx
.cp:
    cmp     ecx, 10
    jge     .next_col
    mov     eax, dword [rsp + 80 + rcx*4]
    mov     dword [rsp + 40 + rcx*4], eax
    inc     ecx
    jmp     .cp
.next_col:
    inc     r9d
    jmp     .col_loop
.done_cols:
    mov     eax, 0x7fffffff
    xor     ecx, ecx
.min:
    cmp     ecx, 10
    jge     .ret
    mov     edx, dword [rsp + 40 + rcx*4]
    cmp     edx, eax
    jge     .min_next
    mov     eax, edx
.min_next:
    inc     ecx
    jmp     .min
.ret:
    add     rsp, 128
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
