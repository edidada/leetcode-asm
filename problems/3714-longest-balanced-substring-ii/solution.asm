; LeetCode 3714. Longest Balanced Substring II
; int longestBalanced(char* s)
;
default rel

section .bss
align 4
f4p:    resd 200005
f4s:    resd 200005
align 8
h4k:    resq 524288
h4v:    resd 524288

section .text

; ---- 在“排除字符 ex、只看 x 与 y 两种字符”的前提下求最长 cnt(x)==cnt(y) 子串 ----
; rdi=s esi=n edx=ex ecx=x r8d=y  -> eax
scanpair:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15d, ecx
    mov     ebx, r8d
    lea     rdi, [rel f4s]
    mov     ecx, r13d
    add     ecx, r13d
    inc     ecx
    mov     eax, -1
    rep stosd
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r10d, r10d
.seg:
    cmp     r8d, r13d
    jge     .sd
    movsxd  rax, r8d
    movzx   edx, byte [r12 + rax]
    cmp     edx, r14d
    jne     .newseg
    inc     r8d
    jmp     .seg
.newseg:
    inc     r9d
    xor     r11d, r11d
    lea     rdi, [rel f4s]
    lea     rsi, [rel f4p]
    movsxd  rdx, r13d
    mov     [rdi + rdx*4], r9d
    mov     [rsi + rdx*4], r8d
.loop:
    cmp     r8d, r13d
    jge     .sd
    movsxd  rax, r8d
    movzx   edx, byte [r12 + rax]
    cmp     edx, r14d
    je      .seg
    inc     r8d
    cmp     edx, r15d
    jne     .isy
    inc     r11d
    jmp     .idx
.isy:
    dec     r11d
.idx:
    mov     edx, r11d
    add     edx, r13d
    movsxd  rdx, edx
    lea     rdi, [rel f4s]
    cmp     [rdi + rdx*4], r9d
    je      .hit
    mov     [rdi + rdx*4], r9d
    lea     rsi, [rel f4p]
    mov     [rsi + rdx*4], r8d
    jmp     .loop
.hit:
    lea     rsi, [rel f4p]
    mov     eax, [rsi + rdx*4]
    mov     ecx, r8d
    sub     ecx, eax
    cmp     ecx, r10d
    jle     .loop
    mov     r10d, ecx
    jmp     .loop
.sd:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global longestBalanced
longestBalanced:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48
    mov     r12, rdi
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r13, rax
    mov     qword [rsp], 0
    test    r13, r13
    jz      .fin
    ; ---- 单一字符的最长连续段 ----
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r10d, r10d
.rl:
    cmp     r8, r13
    jge     .rld
    movzx   eax, byte [r12 + r8]
    cmp     eax, r9d
    jne     .rs
    inc     r10d
    jmp     .rn
.rs:
    cmp     r10d, [rsp]
    jle     .rs2
    mov     [rsp], r10d
.rs2:
    mov     r9d, eax
    mov     r10d, 1
.rn:
    inc     r8
    jmp     .rl
.rld:
    cmp     r10d, [rsp]
    jle     .pair
    mov     [rsp], r10d
.pair:
    ; 排除 c(99)，x=a(97) y=b(98)
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, 99
    mov     ecx, 97
    mov     r8d, 98
    call    scanpair
    cmp     eax, [rsp]
    jle     .p2
    mov     [rsp], eax
.p2:
    ; 排除 b(98)，x=a(97) y=c(99)
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, 98
    mov     ecx, 97
    mov     r8d, 99
    call    scanpair
    cmp     eax, [rsp]
    jle     .p3
    mov     [rsp], eax
.p3:
    ; 排除 a(97)，x=b(98) y=c(99)
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, 97
    mov     ecx, 98
    mov     r8d, 99
    call    scanpair
    cmp     eax, [rsp]
    jle     .tri
    mov     [rsp], eax
.tri:
    ; ---- 三字符完全相等：哈希 (a-b, b-c) 的首次出现位置 ----
    lea     rdi, [rel h4k]
    mov     rax, -1
    mov     ecx, 524288
    rep stosq
    mov     ebx, r13d
    add     ebx, r13d
    inc     ebx
    movsxd  rax, r13d
    imul    rax, rbx
    movsxd  rdx, r13d
    add     rax, rdx
    mov     rcx, rax
    and     rcx, 524287
    lea     rdi, [rel h4k]
    mov     [rdi + rcx*8], rax
    lea     rsi, [rel h4v]
    mov     dword [rsi + rcx*4], 0
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r10d, r10d
    xor     r15, r15
.tl:
    cmp     r15, r13
    jge     .fin
    movzx   eax, byte [r12 + r15]
    cmp     al, 97
    jne     .tb
    inc     r8d
    jmp     .tu
.tb:
    cmp     al, 98
    jne     .tc
    inc     r9d
    jmp     .tu
.tc:
    inc     r10d
.tu:
    inc     r15
    mov     eax, r8d
    sub     eax, r9d
    add     eax, r13d
    movsxd  rax, eax
    imul    rax, rbx
    mov     edx, r9d
    sub     edx, r10d
    add     edx, r13d
    movsxd  rdx, edx
    add     rax, rdx
    mov     rcx, rax
    and     rcx, 524287
.ph:
    lea     rdi, [rel h4k]
    mov     rdx, [rdi + rcx*8]
    cmp     rdx, -1
    je      .emp
    cmp     rdx, rax
    je      .fnd
    inc     rcx
    and     rcx, 524287
    jmp     .ph
.emp:
    mov     [rdi + rcx*8], rax
    lea     rsi, [rel h4v]
    mov     [rsi + rcx*4], r15d
    jmp     .tl
.fnd:
    lea     rsi, [rel h4v]
    mov     edx, r15d
    sub     edx, [rsi + rcx*4]
    cmp     edx, [rsp]
    jle     .tl
    mov     [rsp], edx
    jmp     .tl
.fin:
    mov     eax, [rsp]
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
