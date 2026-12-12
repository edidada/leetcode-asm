; LeetCode 950. Reveal Cards In Increasing Order
; int* deckRevealedIncreasing(int* deck, int deckSize, int* returnSize)
;
; 把牌升序排序后，用「下标队列」反向模拟：依次把当前最小牌放到队首下标，
; 再把下一个下标移到队尾。

%define MAXN 1024

section .bss
align 4
srt: resd MAXN
ans: resd MAXN
q:   resd MAXN * 2

section .text
global deckRevealedIncreasing
deckRevealedIncreasing:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx

    ; 复制到 srt 并插入排序
    lea     rdi, [rel srt]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     ecx, 1
.si:
    cmp     ecx, r12d
    jge     .sid
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     r8d, ecx
    dec     r8d
.sj:
    test    r8d, r8d
    js      .place
    movsxd  rax, r8d
    mov     r9d, [rdi + rax*4]
    cmp     r9d, edx
    jle     .place
    mov     eax, r8d
    inc     eax
    movsxd  rax, eax
    mov     [rdi + rax*4], r9d
    dec     r8d
    jmp     .sj
.place:
    mov     eax, r8d
    inc     eax
    movsxd  rax, eax
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .si
.sid:
    ; 下标队列 0..n-1
    lea     r14, [rel q]
    xor     ecx, ecx
.qinit:
    cmp     ecx, r12d
    jge     .qinitd
    movsxd  rax, ecx
    mov     [r14 + rax*4], ecx
    inc     ecx
    jmp     .qinit
.qinitd:
    xor     r15d, r15d         ; head
    mov     ebp, r12d          ; tail
    lea     rdi, [rel srt]
    lea     rsi, [rel ans]
    xor     r8d, r8d           ; 已放置
.put:
    cmp     r8d, r12d
    jge     .putd
    movsxd  rax, r15d
    mov     ecx, [r14 + rax*4]
    inc     r15d
    movsxd  rax, r8d
    mov     edx, [rdi + rax*4]
    movsxd  rcx, ecx
    mov     [rsi + rcx*4], edx
    ; 队首下标移到队尾
    cmp     r15d, ebp
    jge     .nmis
    movsxd  rax, r15d
    mov     ecx, [r14 + rax*4]
    inc     r15d
    movsxd  rax, ebp
    mov     [r14 + rax*4], ecx
    inc     ebp
.nmis:
    inc     r8d
    jmp     .put
.putd:
    mov     [r13], r12d
    mov     rax, rsi
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits