; LeetCode 3332. Maximum Points Tourist Can Earn
; int maxScore(int n, int k, int **stayScore, int stayScoreSize,
;              int *stayScoreColSize, int **travelScore, int travelScoreSize,
;              int *travelScoreColSize)
; dp[city] 表示当前天结束时的最大得分：
;   newdp[j] = max(dp[j] + stayScore[i][j], max_{h != j}(dp[h] + travelScore[h][j]))
; 初始时（第 0 天之前）所有城市得分都是 0。
;
; System V AMD64 ABI: rdi = n, esi = k, rdx = stayScore, ecx = stayScoreSize,
;                     r8 = stayScoreColSize, r9 = travelScore

default rel

section .bss
align 4
t3332_cur:
    resd 205
t3332_next:
    resd 205

section .text
global maxScore
maxScore:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12d, edi               ; n
    mov     r13d, esi               ; k
    mov     r14, rdx                ; stayScore
    mov     r15, r9                 ; travelScore

    lea     rdi, [rel t3332_cur]
    xor     eax, eax
    mov     ecx, r12d
    rep stosd

    mov     ebp, 1                  ; 第几天
.day:
    cmp     ebp, r13d
    jg      .answer
    lea     eax, [rbp - 1]
    mov     rbx, qword [r14 + rax*8]    ; stayScore[i-1]
    xor     r10d, r10d                  ; 城市 j
.jloop:
    cmp     r10d, r12d
    jge     .swap
    lea     r8, [rel t3332_cur]
    mov     eax, dword [r8 + r10*4]
    add     eax, dword [rbx + r10*4]    ; 停留
    xor     ecx, ecx                    ; 上一城市 h
.tloop:
    cmp     ecx, r12d
    jge     .store
    cmp     ecx, r10d
    je      .tnext
    mov     edx, dword [r8 + rcx*4]
    mov     rsi, qword [r15 + rcx*8]
    add     edx, dword [rsi + r10*4]    ; 从 h 移动到 j
    cmp     edx, eax
    jle     .tnext
    mov     eax, edx
.tnext:
    inc     ecx
    jmp     .tloop
.store:
    lea     r9, [rel t3332_next]
    mov     dword [r9 + r10*4], eax
    inc     r10d
    jmp     .jloop
.swap:
    lea     rdi, [rel t3332_cur]
    lea     rsi, [rel t3332_next]
    mov     ecx, r12d
    rep movsd
    inc     ebp
    jmp     .day

.answer:
    lea     r8, [rel t3332_cur]
    mov     eax, dword [r8]
    xor     ecx, ecx
.amax:
    inc     ecx
    cmp     ecx, r12d
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    cmp     edx, eax
    jle     .amax
    mov     eax, edx
    jmp     .amax
.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
