; LeetCode 3728. Stable Subarrays With Equal Boundary and Interior Sum
; long long countStableSubarrays(int* capacity, int capacitySize)
;
default rel

section .bss
align 8
pf8:    resq 100005
h1:     resq 262144
h2:     resq 262144
hc:     resd 262144

section .text

; ---- 哈希插入：rdi = k1, rsi = k2 ----
hm_add:
    lea     r8, [rel h1]
    lea     r9, [rel h2]
    lea     r10, [rel hc]
    mov     rax, rdi
    imul    rax, rax, 1000003
    mov     rcx, rsi
    imul    rcx, rcx, 1000033
    add     rax, rcx
    and     rax, 262143
.pr:
    mov     rcx, [r8 + rax*8]
    mov     rdx, 0x8000000000000000
    cmp     rcx, rdx
    je      .ins
    cmp     rcx, rdi
    jne     .nx
    cmp     [r9 + rax*8], rsi
    je      .hit
.nx:
    inc     rax
    and     rax, 262143
    jmp     .pr
.ins:
    mov     [r8 + rax*8], rdi
    mov     [r9 + rax*8], rsi
    mov     dword [r10 + rax*4], 1
    ret
.hit:
    inc     dword [r10 + rax*4]
    ret

; ---- 哈希查询：rdi = k1, rsi = k2 -> rax = 次数 ----
hm_get:
    lea     r8, [rel h1]
    lea     r9, [rel h2]
    lea     r10, [rel hc]
    mov     rax, rdi
    imul    rax, rax, 1000003
    mov     rcx, rsi
    imul    rcx, rcx, 1000033
    add     rax, rcx
    and     rax, 262143
.pr:
    mov     rcx, [r8 + rax*8]
    mov     rdx, 0x8000000000000000
    cmp     rcx, rdx
    je      .miss
    cmp     rcx, rdi
    jne     .nx
    cmp     [r9 + rax*8], rsi
    je      .hit
.nx:
    inc     rax
    and     rax, 262143
    jmp     .pr
.hit:
    movsxd  rax, dword [r10 + rax*4]
    ret
.miss:
    xor     eax, eax
    ret

global countStableSubarrays
countStableSubarrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     r12, rdi
    mov     r13d, esi
    lea     rdi, [rel pf8]
    mov     qword [rdi], 0
    xor     ecx, ecx
.pfp:
    cmp     ecx, r13d
    jge     .pfpd
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     rdx, [rdi + rax*8]
    mov     [rdi + rax*8 + 8], rdx
    inc     ecx
    jmp     .pfp
.pfpd:
    lea     rdi, [rel h1]
    mov     rax, 0x8000000000000000
    mov     ecx, 262144
    rep stosq
    xor     r15, r15
    xor     ebx, ebx
.l:
    cmp     ebx, r13d
    jge     .ld
    cmp     ebx, 2
    jl      .q
    mov     eax, ebx
    sub     eax, 2
    movsxd  rax, eax
    movsxd  rdi, dword [r12 + rax*4]
    lea     rsi, [rel pf8]
    mov     rsi, [rsi + rax*8 + 8]
    call    hm_add
.q:
    movsxd  rax, ebx
    movsxd  rdi, dword [r12 + rax*4]
    lea     rsi, [rel pf8]
    mov     rdx, [rsi + rax*8]
    sub     rdx, rdi
    mov     rsi, rdx
    call    hm_get
    add     r15, rax
    inc     ebx
    jmp     .l
.ld:
    mov     rax, r15
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
