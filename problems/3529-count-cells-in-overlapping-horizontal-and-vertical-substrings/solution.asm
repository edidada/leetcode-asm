; LeetCode 3529. Count Cells in Overlapping Horizontal and Vertical Substrings
; int countCells(char **grid, int gridSize, int *gridColSize, char *pattern)
; 水平子串按行优先连续读取（行末接下一行行首，但不从最后一行绕回）；
; 竖直子串按列优先连续读取。分别用 KMP 求所有匹配区间，用差分数组标记覆盖，
; 最后统计同时被水平和竖直匹配覆盖的格子数。
;
; System V AMD64 ABI:
;   rdi = grid, esi = gridSize, rdx = gridColSize, rcx = pattern

default rel

section .bss
align 1
co_h:
    resb 100005
co_v:
    resb 100005
align 4
co_diff:
    resd 100005
co_lps:
    resd 100005

section .text
global countCells
countCells:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; m
    mov     r15d, [rdx]             ; 列数
    mov     r14, rcx                ; pattern
    movsxd  rax, r13d
    imul    rax, r15
    mov     [rsp], rax              ; total = m * n

    ; pattern 长度
    xor     ecx, ecx
.plen:
    cmp     byte [r14 + rcx], 0
    je      .plen_done
    inc     ecx
    jmp     .plen
.plen_done:
    mov     [rsp + 8], ecx          ; L

    lea     rbx, [rel co_lps]
    mov     dword [rbx], 0          ; lps[0] = 0

    ; 清空静态数组
    lea     r8, [rel co_h]
    lea     r9, [rel co_v]
    lea     r10, [rel co_diff]
    xor     ecx, ecx
.clr:
    cmp     rcx, [rsp]
    jg      .clr_done
    mov     byte [r8 + rcx], 0
    mov     byte [r9 + rcx], 0
    mov     dword [r10 + rcx*4], 0
    inc     ecx
    jmp     .clr
.clr_done:

    ; 计算 pattern 的 lps
    xor     eax, eax                ; len
    mov     ecx, 1
    mov     r8d, [rsp + 8]
.lps_loop:
    cmp     ecx, r8d
    jge     .lps_done
    mov     dl, [r14 + rcx]
    cmp     dl, [r14 + rax]
    je      .lps_match
    test    eax, eax
    jz      .lps_zero
    mov     eax, [rbx + rax*4 - 4]
    jmp     .lps_loop
.lps_match:
    inc     eax
    mov     [rbx + rcx*4], eax
    inc     ecx
    jmp     .lps_loop
.lps_zero:
    mov     dword [rbx + rcx*4], 0
    inc     ecx
    jmp     .lps_loop
.lps_done:

    ; 水平 KMP：行优先连续扫描
    xor     ebp, ebp                ; q
    xor     r8d, r8d                ; r
.h_row:
    cmp     r8d, r13d
    jge     .h_done
    movsxd  rax, r8d
    mov     r10, [r12 + rax*8]
    movsxd  rdi, r8d
    imul    rdi, r15                ; r * width
    xor     r9d, r9d                ; c
.h_col:
    cmp     r9d, r15d
    jge     .h_next_row
    movsxd  rax, r9d
    mov     dl, [r10 + rax]
.h_kmp:
    cmp     dl, [r14 + rbp]
    je      .h_match
    test    ebp, ebp
    jz      .h_nomatch
    mov     eax, ebp
    dec     eax
    mov     ebp, [rbx + rax*4]
    jmp     .h_kmp
.h_match:
    inc     ebp
    cmp     ebp, [rsp + 8]
    jl      .h_nomatch
    lea     rsi, [rdi + r9]         ; 匹配结束位置
    movsxd  rcx, ebp
    sub     rsi, rcx
    inc     rsi                     ; 起始位置
    lea     rax, [rel co_diff]
    add     dword [rax + rsi*4], 1
    lea     rsi, [rdi + r9]
    inc     rsi
    add     dword [rax + rsi*4], -1
    mov     eax, ebp
    dec     eax
    mov     ebp, [rbx + rax*4]
.h_nomatch:
    inc     r9d
    jmp     .h_col
.h_next_row:
    inc     r8d
    jmp     .h_row
.h_done:

    ; 前缀和生成水平覆盖
    lea     r8, [rel co_h]
    lea     r9, [rel co_diff]
    xor     ecx, ecx
    xor     edx, edx
.h_pref:
    cmp     rcx, [rsp]
    jge     .h_pref_done
    add     edx, [r9 + rcx*4]
    test    edx, edx
    jle     .h_pref_next
    mov     byte [r8 + rcx], 1
.h_pref_next:
    inc     ecx
    jmp     .h_pref
.h_pref_done:

    ; 重置差分数组
    lea     r9, [rel co_diff]
    xor     ecx, ecx
.rd:
    cmp     rcx, [rsp]
    jg      .rd_done
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .rd
.rd_done:

    ; 竖直 KMP：列优先连续扫描
    xor     ebp, ebp
    xor     r8d, r8d                ; c
.v_col:
    cmp     r8d, r15d
    jge     .v_done
    xor     r9d, r9d                ; r
.v_row:
    cmp     r9d, r13d
    jge     .v_next_col
    movsxd  rax, r9d
    mov     r10, [r12 + rax*8]
    movsxd  rax, r8d
    mov     dl, [r10 + rax]
    movsxd  r11, r8d
    imul    r11, r13
    add     r11, r9                 ; 列优先位置 j
.v_kmp:
    cmp     dl, [r14 + rbp]
    je      .v_match
    test    ebp, ebp
    jz      .v_nomatch
    mov     eax, ebp
    dec     eax
    mov     ebp, [rbx + rax*4]
    jmp     .v_kmp
.v_match:
    inc     ebp
    cmp     ebp, [rsp + 8]
    jl      .v_nomatch
    lea     rax, [rel co_diff]
    movsxd  rcx, ebp
    mov     rsi, r11
    sub     rsi, rcx
    inc     rsi
    add     dword [rax + rsi*4], 1
    lea     rsi, [r11 + 1]
    add     dword [rax + rsi*4], -1
    mov     eax, ebp
    dec     eax
    mov     ebp, [rbx + rax*4]
.v_nomatch:
    inc     r9d
    jmp     .v_row
.v_next_col:
    inc     r8d
    jmp     .v_col
.v_done:

    ; 前缀和并按列优先位置映射回行优先编号
    lea     r8, [rel co_v]
    lea     r9, [rel co_diff]
    xor     ecx, ecx
    xor     r11d, r11d
.vp:
    cmp     rcx, [rsp]
    jge     .count
    add     r11d, [r9 + rcx*4]
    test    r11d, r11d
    jle     .vp_next
    mov     rax, rcx
    xor     edx, edx
    div     r13                     ; rax = c, rdx = r
    imul    rdx, r15                ; r * width
    add     rax, rdx                ; + c
    mov     byte [r8 + rax], 1
.vp_next:
    inc     ecx
    jmp     .vp

.count:
    lea     r8, [rel co_h]
    lea     r9, [rel co_v]
    xor     eax, eax
    xor     ecx, ecx
.cnt:
    cmp     rcx, [rsp]
    jge     .done
    cmp     byte [r8 + rcx], 0
    je      .cnt_next
    cmp     byte [r9 + rcx], 0
    je      .cnt_next
    inc     eax
.cnt_next:
    inc     ecx
    jmp     .cnt
.done:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
