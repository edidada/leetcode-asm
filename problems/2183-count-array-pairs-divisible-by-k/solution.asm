; LeetCode 2183. Count Array Pairs Divisible by K
; long long countPairs(int* nums, int numsSize, int k)
;
; a*b 能被 k 整除 <=> b 是 k/gcd(a,k) 的倍数。
; 先 sieve 出「值域内每个 d 的倍数个数」，再逐元素查表，减去自配对后除 2。

section .bss
cnt3: resd 100005
mul3: resd 100005

section .text

; gcd(edi, esi) -> eax
gcd3:
    mov     eax, edi
    mov     ecx, esi
.g:
    test    ecx, ecx
    jz      .gd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .g
.gd:
    ret

global countPairs
countPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi
    mov     r12d, esi                ; n
    mov     r13d, edx                ; k
    ; 清表
    lea     rdi, [rel cnt3]
    xor     ecx, ecx
.z:
    cmp     ecx, 100001
    jge     .zd
    movsxd  rax, ecx
    mov     dword [rdi + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    ; 统计值出现次数
    xor     ecx, ecx
.c:
    cmp     ecx, r12d
    jge     .cd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rdx, edx
    lea     rdi, [rel cnt3]
    inc     dword [rdi + rdx*4]
    inc     ecx
    jmp     .c
.cd:
    ; mul3[d] = Σ cnt3[d], cnt3[2d], ...
    lea     rdi, [rel mul3]
    lea     rsi, [rel cnt3]
    mov     ecx, 1
.d:
    cmp     ecx, 100000
    jg      .dd
    xor     r8d, r8d
    mov     r9d, ecx
.m:
    cmp     r9d, 100000
    jg      .md
    movsxd  rax, r9d
    add     r8d, [rsi + rax*4]
    add     r9d, ecx
    jmp     .m
.md:
    movsxd  rax, ecx
    mov     [rdi + rax*4], r8d
    inc     ecx
    jmp     .d
.dd:
    xor     r14, r14                 ; 有序对总数
    xor     r15, r15                 ; 自配对个数
    xor     ebp, ebp
.e:
    cmp     ebp, r12d
    jge     .ed
    movsxd  rax, ebp
    mov     edi, [rbx + rax*4]
    mov     esi, r13d
    call    gcd3
    mov     ecx, r13d
    xor     edx, edx
    mov     r8d, eax
    mov     eax, ecx
    div     r8d                      ; k / gcd
    movsxd  rax, eax
    lea     rdi, [rel mul3]
    movsxd  rdx, dword [rdi + rax*4]
    add     r14, rdx
    ; 自配对：a*a % k == 0
    movsxd  rax, ebp
    movsxd  r8, dword [rbx + rax*4]
    imul    r8, r8
    mov     rax, r8
    xor     edx, edx
    movsxd  r9, r13d
    div     r9
    test    edx, edx
    jnz     .nx
    inc     r15
.nx:
    inc     ebp
    jmp     .e
.ed:
    sub     r14, r15
    shr     r14, 1
    mov     rax, r14
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
