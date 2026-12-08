; LeetCode 3413. Maximum Coins From K Consecutive Bags
; long long maximumCoins(int **coins, int coinsSize, int *coinsColSize, int k)
; 固定长度 k 的窗口总收益 F(x) 关于起点 x 是分段线性的，转折点只可能是
; 某个区间的左端点 l_i 或 r_i - k + 1。枚举这 2n 个候选起点并直接累加
; 各区间与窗口的重叠长度，取最大值。
;
; System V AMD64 ABI: rdi = coins, esi = coinsSize, rdx = coinsColSize, ecx = k

default rel

section .text
global maximumCoins
maximumCoins:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     r12d, esi                   ; m
    movsxd  r13, ecx                    ; k
    mov     r14, rdi                    ; coins
    mov     qword [rsp], 0              ; best
    xor     ebx, ebx                    ; i
.cand_loop:
    cmp     ebx, r12d
    jge     .done
    mov     r8, qword [r14 + rbx * 8]
    movsxd  r15, dword [r8]             ; l_i
    movsxd  rbp, dword [r8 + 4]         ; r_i
    mov     rdi, r15
    call    mc_eval
    cmp     rax, qword [rsp]
    jle     .try2
    mov     qword [rsp], rax
.try2:
    mov     rdi, rbp
    sub     rdi, r13
    inc     rdi                         ; x = r_i - k + 1
    call    mc_eval
    cmp     rax, qword [rsp]
    jle     .next
    mov     qword [rsp], rax
.next:
    inc     ebx
    jmp     .cand_loop
.done:
    mov     rax, qword [rsp]
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 计算窗口 [x, x + k - 1] 的收益；rdi = x，r14 = coins，r12d = m，r13 = k
mc_eval:
    xor     eax, eax
    xor     ecx, ecx
    lea     rsi, [rdi + r13 - 1]        ; end = x + k - 1
.ev_loop:
    cmp     ecx, r12d
    jge     .ev_done
    mov     r8, qword [r14 + rcx * 8]
    movsxd  r9, dword [r8]              ; l
    movsxd  r10, dword [r8 + 4]         ; r
    mov     r11, r9
    cmp     r11, rdi
    jge     .lo_ok
    mov     r11, rdi                    ; lo = max(l, x)
.lo_ok:
    mov     rdx, r10
    cmp     rdx, rsi
    jle     .hi_ok
    mov     rdx, rsi                    ; hi = min(r, end)
.hi_ok:
    sub     rdx, r11
    js      .ev_next
    inc     rdx                         ; 重叠长度
    movsxd  r11, dword [r8 + 8]         ; 每个位置的收益
    imul    rdx, r11
    add     rax, rdx
.ev_next:
    inc     ecx
    jmp     .ev_loop
.ev_done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
