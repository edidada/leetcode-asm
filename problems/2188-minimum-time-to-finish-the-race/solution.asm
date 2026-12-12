; LeetCode 2188. Minimum Time to Finish the Race
; int minimumFinishTime(int** tires, int tiresSize, int* tiresColSize,
;                       int changeTime, int numLaps)
;
; best[k]：同一条胎连续跑 k 圈的最短时间（k 到 17 就够，再长必换胎更优）。
; dp[l] = min(dp[l-k] + changeTime + best[k])，其中 k == l 时无需 changeTime。

section .bss
best8:  resq 40
dp88:   resq 1005
kb88:   resd 1

section .text
global minimumFinishTime
minimumFinishTime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; tires
    mov     r12d, esi                ; tiresSize
    mov     r13d, ecx                ; changeTime
    mov     r14d, r8d                ; numLaps
    ; best[1..18] 初始化为很大值
    lea     rdi, [rel best8]
    mov     ecx, 1
.ib:
    cmp     ecx, 20
    jge     .ibd
    movsxd  rax, ecx
    mov     rdx, 0x3FFFFFFFFFFFFFFF
    mov     [rdi + rax*8], rdx
    inc     ecx
    jmp     .ib
.ibd:
    ; 逐条胎累计
    xor     r15d, r15d               ; t
.t:
    cmp     r15d, r12d
    jge     .td
    movsxd  rax, r15d
    mov     rdx, [rbx + rax*8]
    movsxd  r8, dword [rdx]          ; f
    movsxd  r9, dword [rdx + 4]      ; r
    mov     r10, r8                  ; 当前圈耗时
    xor     r11, r11                 ; 累计
    mov     ecx, 1                   ; k
.k:
    cmp     ecx, 18
    jg      .td
    add     r11, r10
    ; 饱和
    mov     rax, 0x00038D7EA4C68000
    cmp     r11, rax
    jle     .cmpb
    mov     r11, rax
.cmpb:
    lea     rdi, [rel best8]
    movsxd  rax, ecx
    cmp     r11, [rdi + rax*8]
    jge     .nxk
    mov     [rdi + rax*8], r11
.nxk:
    ; r10 *= r，饱和后跳出
    mov     rax, 0x00038D7EA4C68000
    cmp     r10, rax
    jge     .td
    imul    r10, r9
    inc     ecx
    jmp     .k
.td:
    ; dp
    lea     rdi, [rel dp88]
    mov     qword [rdi], 0
    mov     ebp, 1                   ; l
.l:
    cmp     ebp, r14d
    jg      .ld
    mov     rax, 0x3FFFFFFFFFFFFFFF
    mov     [rdi + rbp*8], rax       ; dp[l] = INF
    mov     ecx, 1                   ; k
.kk:
    cmp     ecx, ebp
    jg      .kkd
    cmp     ecx, 18
    jg      .kkd
    lea     r8, [rel best8]
    movsxd  rax, ecx
    mov     r9, [r8 + rax*8]         ; best[k]
    mov     r10, 0x3FFFFFFFFFFFFFFF
    cmp     r9, r10
    jge     .nxk2
    ; base = dp[l-k]
    mov     eax, ebp
    sub     eax, ecx
    movsxd  rax, eax
    mov     r10, [rdi + rax*8]
    mov     r11, 0x3FFFFFFFFFFFFFFF
    cmp     r10, r11
    jge     .nxk2
    add     r10, r9
    cmp     ecx, ebp
    je      .noadd
    movsxd  r11, r13d
    add     r10, r11
.noadd:
    movsxd  rax, ebp
    cmp     r10, [rdi + rax*8]
    jge     .nxk2
    mov     [rdi + rax*8], r10
.nxk2:
    inc     ecx
    jmp     .kk
.kkd:
    inc     ebp
    jmp     .l
.ld:
    movsxd  rax, r14d
    mov     eax, [rdi + rax*8]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
