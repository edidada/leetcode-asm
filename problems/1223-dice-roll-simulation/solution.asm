; LeetCode 1223. Dice Roll Simulation
; int dieSimulator(int n, int* rollMax, int rollMaxSize)
;
; dp[f][k] = 以面 f 结束、且 f 连续出现 k 次的方案数（k <= rollMax[f] <= 15）。
; 每一步：new[f][1] = total - sum_k dp[f][k]（换面）；new[f][k+1] += dp[f][k]（继续同面）

section .bss
align 8
ds_cur: resd 96
ds_nxt: resd 96

section .text
global dieSimulator
dieSimulator:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     [rsp], rdi                ; n
    mov     [rsp + 8], rsi            ; rollMax
    mov     r12, 1000000007

    ; dp 清零
    lea     rdi, [rel ds_cur]
    mov     ecx, 96
    xor     eax, eax
    rep stosd
    ; 第一个骰子：每个面连续 1 次
    lea     rdi, [rel ds_cur]
    xor     ecx, ecx
.i1:
    cmp     ecx, 6
    jge     .i1d
    mov     eax, ecx
    shl     eax, 4
    inc     eax
    cdqe
    mov     dword [rdi + rax*4], 1
    inc     ecx
    jmp     .i1
.i1d:
    mov     r13d, 1                   ; step
.l:
    mov     eax, [rsp]
    cmp     r13d, eax
    jge     .done
    ; total = sum dp
    lea     rdi, [rel ds_cur]
    xor     r14, r14
    xor     ecx, ecx
.s1:
    cmp     ecx, 96
    jge     .s1d
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]
    add     r14, rax
    inc     ecx
    jmp     .s1
.s1d:
    mov     rax, r14
    xor     edx, edx
    div     r12
    mov     r14, rdx                  ; total mod

    ; 清空 nxt
    lea     rdi, [rel ds_nxt]
    mov     ecx, 96
    xor     eax, eax
    rep stosd

    xor     ebx, ebx                  ; f
.f1:
    cmp     ebx, 6
    jge     .f1d
    lea     rdi, [rel ds_cur]
    mov     eax, ebx
    shl     eax, 4
    cdqe
    add     rdi, 0
    mov     rbp, rax                  ; f*16
    ; sumf = sum_k dp[f][k], k=1..15
    xor     r15, r15
    mov     ecx, 1
.s2:
    cmp     ecx, 16
    jge     .s2d
    movsxd  rax, ecx
    add     rax, rbp
    mov     eax, [rdi + rax*4]
    add     r15, rax
    inc     ecx
    jmp     .s2
.s2d:
    mov     rax, r15
    xor     edx, edx
    div     r12
    mov     r15, rdx                  ; sumf mod
    ; new[f][1] = (total - sumf) mod
    mov     rax, r14
    sub     rax, r15
    jns     .pos
    add     rax, r12
.pos:
    lea     rdi, [rel ds_nxt]
    mov     rcx, rbp
    inc     rcx
    mov     [rdi + rcx*4], eax
    ; new[f][k+1] = dp[f][k]，k < rollMax[f]
    mov     rsi, [rsp + 8]
    movsxd  rcx, ebx
    mov     ecx, [rsi + rcx*4]        ; rollMax[f]
    mov     edx, 1
.s3:
    cmp     edx, ecx
    jge     .s3d
    lea     rdi, [rel ds_cur]
    mov     eax, edx
    add     rax, rbp
    mov     eax, [rdi + rax*4]
    lea     rdi, [rel ds_nxt]
    mov     rsi, rbp
    add     rsi, rdx
    inc     rsi
    mov     [rdi + rsi*4], eax
    inc     edx
    jmp     .s3
.s3d:
    inc     ebx
    jmp     .f1
.f1d:
    ; cur = nxt
    lea     rsi, [rel ds_nxt]
    lea     rdi, [rel ds_cur]
    mov     ecx, 96
.cp:
    test    ecx, ecx
    jz      .cpd
    mov     eax, [rsi]
    mov     [rdi], eax
    add     rsi, 4
    add     rdi, 4
    dec     ecx
    jmp     .cp
.cpd:
    inc     r13d
    jmp     .l
.done:
    lea     rdi, [rel ds_cur]
    xor     r15, r15
    xor     ecx, ecx
.s4:
    cmp     ecx, 96
    jge     .s4d
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]
    add     r15, rax
    inc     ecx
    jmp     .s4
.s4d:
    mov     rax, r15
    xor     edx, edx
    div     r12
    mov     rax, rdx
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits