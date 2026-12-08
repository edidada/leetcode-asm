; LeetCode 3333. Find the Original Typed String II
; int possibleStringCount(char *word, int k)
; 把 word 分成若干连续相同字符段，设第 i 段长度为 L_i。
; 原始字符串每段至少保留 1 个字符，方案总数为 prod(L_i)。
; 再减去所有长度 < k 的方案数（DP + 前缀和）。
;
; System V AMD64 ABI: rdi = word, esi = k, 返回值 eax

default rel

section .bss
align 4
t3333_runs:
    resd 500005
t3333_dp:
    resd 500005
t3333_ndp:
    resd 500005
t3333_pref:
    resd 500005

section .text
global possibleStringCount
possibleStringCount:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; word
    mov     r13d, esi               ; k

    xor     r14d, r14d
.slen:
    cmp     byte [r12 + r14], 0
    je      .runs
    inc     r14d
    jmp     .slen

.runs:
    lea     r8, [rel t3333_runs]
    xor     r9d, r9d                ; 段数
    xor     ecx, ecx
    mov     r15, 1                  ; 总方案数
    mov     r11, 1000000007
.runloop:
    cmp     ecx, r14d
    jge     .runs_done
    movzx   eax, byte [r12 + rcx]
    mov     edx, 1
.rlen:
    lea     esi, [rcx + 1]
    cmp     esi, r14d
    jge     .rend
    cmp     byte [r12 + rsi], al
    jne     .rend
    inc     edx
    inc     ecx
    jmp     .rlen
.rend:
    mov     dword [r8 + r9*4], edx
    inc     r9d
    mov     eax, edx
    imul    rax, r15
    xor     edx, edx
    div     r11
    mov     r15, rdx
    inc     ecx
    jmp     .runloop

.runs_done:
    cmp     r9d, r13d
    jl      .dp
    mov     rax, r15                ; 最小长度已经 >= k
    jmp     .ret

.dp:
    cmp     r13d, r14d
    jle     .dp_go
    xor     eax, eax                ; k 大于字符串长度，无解
    jmp     .ret
.dp_go:
    lea     r8, [rel t3333_dp]
    mov     rdi, r8
    xor     eax, eax
    mov     ecx, r13d
    rep stosd
    mov     dword [r8], 1
    lea     r11, [rel t3333_pref]
    lea     rbp, [rel t3333_ndp]
    xor     r10d, r10d              ; 段下标
.dp_run:
    cmp     r10d, r9d
    jge     .dp_sum
    lea     rax, [rel t3333_runs]
    mov     ebx, dword [rax + r10*4]    ; 本段长度
    mov     dword [r11], 0
    xor     ecx, ecx
.pref:
    cmp     ecx, r13d
    jge     .ndp
    mov     eax, dword [r11 + rcx*4]
    add     eax, dword [r8 + rcx*4]
    cmp     eax, 1000000007
    jl      .pstore
    sub     eax, 1000000007
.pstore:
    mov     dword [r11 + rcx*4 + 4], eax
    inc     ecx
    jmp     .pref
.ndp:
    xor     ecx, ecx
.sloop:
    cmp     ecx, r13d
    jge     .advance
    mov     eax, dword [r11 + rcx*4]
    mov     edx, ecx
    sub     edx, ebx
    jns     .lok
    xor     edx, edx
.lok:
    sub     eax, dword [r11 + rdx*4]
    jns     .sstore
    add     eax, 1000000007
.sstore:
    mov     dword [rbp + rcx*4], eax
    inc     ecx
    jmp     .sloop
.advance:
    mov     rdi, r8
    mov     rsi, rbp
    mov     ecx, r13d
    rep movsd
    inc     r10d
    jmp     .dp_run

.dp_sum:
    lea     r8, [rel t3333_dp]
    xor     eax, eax
    xor     ecx, ecx
.sumloop:
    cmp     ecx, r13d
    jge     .subtract
    add     eax, dword [r8 + rcx*4]
    cmp     eax, 1000000007
    jl      .snext
    sub     eax, 1000000007
.snext:
    inc     ecx
    jmp     .sumloop
.subtract:
    mov     rdx, r15
    mov     ecx, eax
    sub     rdx, rcx
    jns     .ok2
    add     rdx, 1000000007
.ok2:
    mov     rax, rdx

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
