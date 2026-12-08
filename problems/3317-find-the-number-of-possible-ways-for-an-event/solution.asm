; LeetCode 3317. Find the Number of Possible Ways for an Event
; int numberOfWays(int n, int x, int y)
; dp[j] = 把前 i 个表演者安排到恰好 j 个非空舞台（舞台有标号）的方案数：
;   dp[j] = dp[j] * j + dp[j-1] * (x - j + 1)
; 最终答案 = sum(dp[j] * y^j)。
;
; System V AMD64 ABI: rdi = n, esi = x, edx = y, 返回值 eax

default rel

section .bss
align 4
t3317_dp:
    resd 1005

section .text
global numberOfWays
numberOfWays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi               ; n
    mov     r13d, esi               ; x
    mov     r14d, edx               ; y
    mov     r15, 1000000007         ; MOD

    lea     r8, [rel t3317_dp]
    xor     ecx, ecx
.clr:
    cmp     ecx, r13d
    jg      .init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .clr
.init:
    mov     dword [r8], 1

    mov     r9d, 1                  ; i
.i_loop:
    cmp     r9d, r12d
    jg      .sum
    mov     r10d, r9d
    cmp     r10d, r13d
    jle     .jm
    mov     r10d, r13d
.jm:
    mov     ecx, r10d
.j_loop:
    test    ecx, ecx
    jz      .next_i
    movsxd  rax, dword [r8 + rcx*4]
    imul    rax, rcx                ; dp[j] * j
    mov     r11, rax
    movsxd  rax, dword [r8 + rcx*4 - 4]
    mov     edx, r13d
    sub     edx, ecx
    inc     edx                     ; x - j + 1
    imul    rax, rdx
    add     rax, r11
    xor     edx, edx
    div     r15
    mov     dword [r8 + rcx*4], edx
    dec     ecx
    jmp     .j_loop
.next_i:
    cmp     r9d, 1
    jne     .nozero
    mov     dword [r8], 0           ; i >= 1 时 f[i][0] = 0
.nozero:
    inc     r9d
    jmp     .i_loop

.sum:
    xor     r11, r11                ; ans
    mov     r12, 1                  ; power = y^j
    mov     ecx, 1
.sloop:
    cmp     ecx, r13d
    jg      .done
    mov     rax, r12
    imul    rax, r14
    xor     edx, edx
    div     r15
    mov     r12, rdx                ; power = power * y % MOD
    movsxd  rax, dword [r8 + rcx*4]
    imul    rax, r12
    xor     edx, edx
    div     r15
    add     r11, rdx
    mov     rax, r11
    xor     edx, edx
    div     r15
    mov     r11, rdx                ; ans %= MOD
    inc     ecx
    jmp     .sloop

.done:
    mov     rax, r11
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
