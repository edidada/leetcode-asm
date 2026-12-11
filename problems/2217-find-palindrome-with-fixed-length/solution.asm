; LeetCode 2217. Find Palindrome With Fixed Length
; long long* kthPalindrome(int* queries, int queriesSize, int intLength, int* returnSize)
;
; 长度 L 的回文由前 h=(L+1)/2 位唯一确定：第 k 个的前半段是 10^(h-1)+k-1。
; 前半段拆位后镜像拼回（L 为奇数时跳过末位），总数 9*10^(h-1) 之外返回 -1。

section .bss
res17:  resq 50005
dig17:  resq 16

section .text
global kthPalindrome
kthPalindrome:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; queries
    mov     r12d, esi                ; m
    mov     r13d, edx                ; intLength
    mov     r15, rcx                 ; returnSize
    mov     [r15], r12d
    mov     eax, r13d
    inc     eax
    shr     eax, 1
    mov     r14d, eax                ; h
    mov     r8, 1                    ; base = 10^(h-1)
    mov     ecx, 1
.p10:
    cmp     ecx, r14d
    jge     .p10d
    imul    r8, r8, 10
    inc     ecx
    jmp     .p10
.p10d:
    mov     r9, r8
    imul    r9, r9, 9                ; 可用个数
    xor     ebp, ebp
.q:
    cmp     ebp, r12d
    jge     .done
    movsxd  rax, ebp
    movsxd  r10, dword [rbx + rax*4] ; k
    lea     r11, [rel res17]
    cmp     r10, r9
    jg      .neg
    mov     rax, r8
    add     rax, r10
    dec     rax                      ; x
    ; 拆位（大端）
    lea     rdi, [rel dig17]
    mov     ecx, r14d
    dec     ecx
    mov     r10, 10
.dig:
    xor     edx, edx
    div     r10
    movsxd  rsi, ecx
    mov     [rdi + rsi*8], rdx
    dec     ecx
    jns     .dig
    ; 拼前半段
    xor     rax, rax
    xor     ecx, ecx
.f1:
    cmp     ecx, r14d
    jge     .f1d
    imul    rax, rax, 10
    movsxd  rdx, ecx
    add     rax, [rdi + rdx*8]
    inc     ecx
    jmp     .f1
.f1d:
    ; 镜像起始下标：L 偶数从 h-1，奇数从 h-2
    mov     edx, r14d
    dec     edx
    mov     r10d, r13d
    and     r10d, 1
    test    r10d, r10d
    jz      .m2
    dec     edx
.m2:
.f2:
    cmp     edx, 0
    jl      .f2d
    imul    rax, rax, 10
    movsxd  rsi, edx
    add     rax, [rdi + rsi*8]
    dec     edx
    jmp     .f2
.f2d:
    movsxd  rdx, ebp
    mov     [r11 + rdx*8], rax
    jmp     .nxq
.neg:
    movsxd  rdx, ebp
    mov     qword [r11 + rdx*8], -1
.nxq:
    inc     ebp
    jmp     .q
.done:
    lea     rax, [rel res17]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
