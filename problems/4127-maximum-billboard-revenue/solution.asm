; LeetCode 4127. Maximum Billboard Revenue
; long long maxRevenue(int *positions, int n, int *revenue, int m,
;                      int gap, int boost)
;
; 分层 DP：
;   f[i] = 只建普通广告牌时，前 i+1 座城市能取得的最大收益
;          f[i] = max(f[i-1], revenue[i] + f[p]), p 是最后一个满足
;          positions[p] <= positions[i] - gap 的下标
;   g[i] = 只建普通广告牌时，从城市 i 往后的最大收益（对称，从右往左算）
; 枚举数字广告牌建在城市 i：
;   总收益 = boost * revenue[i] + f[p2] + g[q2]
;   p2 是最后一个 positions[p2] <= positions[i] - 2*gap 的下标
;   q2 是第一个 positions[q2] >= positions[i] + 2*gap 的下标
; 答案取「不放数字广告牌」与「放数字广告牌」的较大值。
;
; System V AMD64 ABI: rdi = positions, esi = n, rdx = revenue, ecx = m,
;                     r8d = gap, r9d = boost

default rel

%define MAXN 100000

section .bss
align 8
f:  resq MAXN
g:  resq MAXN
af: resq MAXN
bg: resq MAXN

section .text
global maxRevenue
maxRevenue:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi                ; positions
    mov     r12d, esi               ; n
    mov     r13, rdx                ; revenue
    mov     r14d, r8d               ; gap
    mov     r15d, r9d               ; boost

    lea     r10, [rel f]
    lea     r11, [rel g]

    ; ---- f[i] ----
    xor     ebp, ebp                ; i
    mov     r8d, -1                 ; p
.l1:
    cmp     ebp, r12d
    jge     .l1d
    movsxd  rax, ebp
    mov     ecx, dword [rbx + rax*4]   ; positions[i]
    sub     ecx, r14d                  ; target = positions[i] - gap
.adv1:
    lea     edx, [r8 + 1]
    cmp     edx, r12d
    jge     .adv1d
    movsxd  rsi, edx
    cmp     dword [rbx + rsi*4], ecx
    jg      .adv1d
    mov     r8d, edx
    jmp     .adv1
.adv1d:
    xor     esi, esi                ; prev = 0
    test    r8d, r8d
    js      .noprev1
    movsxd  rdx, r8d
    mov     rsi, qword [r10 + rdx*8]
.noprev1:
    movsxd  rdx, ebp
    movsxd  rax, dword [r13 + rdx*4]
    add     rax, rsi                ; cur = revenue[i] + prev
    test    ebp, ebp
    jz      .store1
    movsxd  rcx, ebp
    mov     rdi, qword [r10 + rcx*8 - 8]  ; f[i-1]
    cmp     rdi, rax
    jle     .store1
    mov     rax, rdi
.store1:
    movsxd  rcx, ebp
    mov     qword [r10 + rcx*8], rax
    inc     ebp
    jmp     .l1
.l1d:

    ; ---- g[i] ----
    lea     ebp, [r12 - 1]         ; i = n - 1
    mov     r8d, r12d               ; q
.l2:
    test    ebp, ebp
    js      .l2d
    movsxd  rax, ebp
    mov     ecx, dword [rbx + rax*4]
    add     ecx, r14d               ; positions[i] + gap
.adv2:
    lea     edx, [r8 - 1]
    test    edx, edx
    js      .adv2d
    movsxd  rsi, edx
    cmp     dword [rbx + rsi*4], ecx
    jl      .adv2d
    mov     r8d, edx
    jmp     .adv2
.adv2d:
    xor     esi, esi
    cmp     r8d, r12d
    jge     .nonext2
    movsxd  rdx, r8d
    mov     rsi, qword [r11 + rdx*8]
.nonext2:
    movsxd  rdx, ebp
    movsxd  rax, dword [r13 + rdx*4]
    add     rax, rsi
    lea     ecx, [rbp + 1]
    cmp     ecx, r12d
    jge     .store2
    movsxd  rcx, ecx
    mov     rdi, qword [r11 + rcx*8]      ; g[i+1]
    cmp     rdi, rax
    jle     .store2
    mov     rax, rdi
.store2:
    movsxd  rcx, ebp
    mov     qword [r11 + rcx*8], rax
    dec     ebp
    jmp     .l2
.l2d:

    ; ---- af[i] = 左半部分只放普通广告牌的最优值（间距 2*gap）----
    lea     r9, [rel af]
    xor     ebp, ebp
    mov     r8d, -1
    lea     edi, [r14 + r14]      ; 2 * gap
.l3:
    cmp     ebp, r12d
    jge     .l3d
    movsxd  rax, ebp
    mov     ecx, dword [rbx + rax*4]
    sub     ecx, edi
.adv3:
    lea     edx, [r8 + 1]
    cmp     edx, r12d
    jge     .adv3d
    movsxd  rsi, edx
    cmp     dword [rbx + rsi*4], ecx
    jg      .adv3d
    mov     r8d, edx
    jmp     .adv3
.adv3d:
    xor     eax, eax
    test    r8d, r8d
    js      .store3
    movsxd  rdx, r8d
    mov     rax, qword [r10 + rdx*8]
.store3:
    movsxd  rcx, ebp
    mov     qword [r9 + rcx*8], rax
    inc     ebp
    jmp     .l3
.l3d:

    ; ---- bg[i] = 右半部分只放普通广告牌的最优值（间距 2*gap）----
    lea     r9, [rel bg]
    lea     ebp, [r12 - 1]
    mov     r8d, r12d
    lea     edi, [r14 + r14]
.l4:
    test    ebp, ebp
    js      .l4d
    movsxd  rax, ebp
    mov     ecx, dword [rbx + rax*4]
    add     ecx, edi
.adv4:
    lea     edx, [r8 - 1]
    test    edx, edx
    js      .adv4d
    movsxd  rsi, edx
    cmp     dword [rbx + rsi*4], ecx
    jl      .adv4d
    mov     r8d, edx
    jmp     .adv4
.adv4d:
    xor     eax, eax
    cmp     r8d, r12d
    jge     .store4
    movsxd  rdx, r8d
    mov     rax, qword [r11 + rdx*8]
.store4:
    movsxd  rcx, ebp
    mov     qword [r9 + rcx*8], rax
    dec     ebp
    jmp     .l4
.l4d:

    ; ---- 汇总 ----
    movsxd  rcx, r12d
    mov     rdi, qword [r10 + rcx*8 - 8]  ; 不放数字广告牌的答案 f[n-1]
    lea     r9, [rel af]
    lea     rsi, [rel bg]
    xor     ebp, ebp
.l5:
    cmp     ebp, r12d
    jge     .l5d
    movsxd  rcx, ebp
    movsxd  rax, dword [r13 + rcx*4]
    imul    rax, r15                     ; boost * revenue[i]
    add     rax, qword [r9 + rcx*8]
    add     rax, qword [rsi + rcx*8]
    cmp     rax, rdi
    jle     .l5n
    mov     rdi, rax
.l5n:
    inc     ebp
    jmp     .l5
.l5d:
    mov     rax, rdi

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

