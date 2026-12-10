; LeetCode 1335. Minimum Difficulty of a Job Schedule
; int minDifficulty(int* jobDifficulty, int jobDifficultySize, int d)
;
; dp[j][i]：前 i 个任务分成 j 天的最小难度，dp[j][i] = min_p(dp[j-1][p] + max(a[p..i-1]))。

%define INF 1000000000

section .bss
align 16
dp35: resd 3200

section .text
global minDifficulty
minDifficulty:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi                 ; n
    mov     r13d, edx                 ; d
    cmp     r12d, r13d
    jge     .go
    mov     eax, -1
    jmp     .ret
.go:
    lea     r14, [rel dp35]
    ; dp[0][0] = 0，其余 INF
    xor     ecx, ecx
.z:
    cmp     ecx, 3200
    jge     .zi
    mov     dword [r14 + rcx*4], INF
    inc     ecx
    jmp     .z
.zi:
    mov     dword [r14], 0

    mov     r8d, 1                    ; day
.dl:
    cmp     r8d, r13d
    jg      .fin
    mov     r9d, r8d                  ; i 至少 day 个任务
.di:
    cmp     r9d, r12d
    jg      .dn
    mov     r10d, INF                 ; best
    xor     r11d, r11d                ; curMax
    mov     ecx, r9d
    dec     ecx                       ; p = i-1
.dp:
    mov     eax, r8d
    dec     eax
    cmp     ecx, eax
    jl      .dpd
    mov     edx, [rbx + rcx*4]
    cmp     edx, r11d
    jle     .nmx
    mov     r11d, edx
.nmx:
    ; dp[day-1][p]
    mov     eax, r8d
    dec     eax
    imul    eax, 320
    add     eax, ecx
    movsxd  rax, eax
    mov     edx, [r14 + rax*4]
    cmp     edx, INF
    jge     .dpn
    add     edx, r11d
    cmp     edx, r10d
    jge     .dpn
    mov     r10d, edx
.dpn:
    dec     ecx
    jmp     .dp
.dpd:
    mov     eax, r8d
    imul    eax, 320
    add     eax, r9d
    movsxd  rax, eax
    mov     [r14 + rax*4], r10d
    inc     r9d
    jmp     .di
.dn:
    inc     r8d
    jmp     .dl
.fin:
    mov     eax, r13d
    imul    eax, 320
    add     eax, r12d
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    cmp     eax, INF
    jl      .ret
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits