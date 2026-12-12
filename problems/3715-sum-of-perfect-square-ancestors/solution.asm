; LeetCode 3715. Sum of Perfect Square Ancestors
; long long sumOfAncestors(int n, int** edges, int edgesSize, int* edgesColSize, int* nums, int numsSize)
;
default rel

section .bss
align 4
k5e:    resd 100001
deg5:   resd 100005
sv5:    resd 100005
ps5:    resd 100005
adj5:   resd 200005
it5:    resd 100005
par5:   resd 100005
cnt5:   resd 100001
stk5:   resd 100005

section .text

; ---- 平方自由核：edi = 值 -> eax = 核（带记忆化） ----
kernf:
    lea     rsi, [rel k5e]
    movsxd  rax, edi
    mov     ecx, [rsi + rax*4]
    test    ecx, ecx
    jnz     .hit
    mov     ecx, edi
    mov     r10d, 2
.loop:
    mov     eax, r10d
    imul    eax, r10d
    cmp     eax, ecx
    jg      .done
.wh:
    mov     eax, r10d
    imul    eax, r10d
    mov     r11d, eax
    mov     eax, ecx
    xor     edx, edx
    div     r11d
    test    edx, edx
    jnz     .next
    mov     ecx, eax
    jmp     .wh
.next:
    inc     r10d
    jmp     .loop
.done:
    lea     rsi, [rel k5e]
    movsxd  rax, edi
    mov     [rsi + rax*4], ecx
    mov     eax, ecx
    ret
.hit:
    mov     eax, ecx
    ret

global sumOfAncestors
sumOfAncestors:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, edi
    mov     r13, rsi
    mov     [rsp], edx
    mov     r15, r8
    lea     rdi, [rel deg5]
    mov     ecx, r12d
    xor     eax, eax
    rep stosd
    xor     ebx, ebx
.dl:
    cmp     ebx, [rsp]
    jge     .dld
    movsxd  rax, ebx
    mov     rsi, [r13 + rax*8]
    lea     rdx, [rel deg5]
    mov     eax, [rsi]
    movsxd  rax, eax
    inc     dword [rdx + rax*4]
    mov     eax, [rsi + 4]
    movsxd  rax, eax
    inc     dword [rdx + rax*4]
    inc     ebx
    jmp     .dl
.dld:
    lea     rdi, [rel sv5]
    lea     rsi, [rel deg5]
    xor     ecx, ecx
    xor     eax, eax
.pf:
    cmp     ecx, r12d
    jge     .pfd
    mov     [rdi + rcx*4], eax
    movsxd  rdx, ecx
    mov     edx, [rsi + rdx*4]
    add     eax, edx
    inc     ecx
    jmp     .pf
.pfd:
    mov     [rdi + rcx*4], eax
    lea     rdi, [rel ps5]
    lea     rsi, [rel sv5]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jg      .cpd
    mov     eax, [rsi + rcx*4]
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    xor     ebx, ebx
.el:
    cmp     ebx, [rsp]
    jge     .eld
    movsxd  rax, ebx
    mov     rsi, [r13 + rax*8]
    mov     r8d, [rsi]
    mov     r9d, [rsi + 4]
    lea     rdi, [rel ps5]
    movsxd  rdx, r8d
    mov     eax, [rdi + rdx*4]
    lea     rsi, [rel adj5]
    movsxd  rcx, eax
    mov     [rsi + rcx*4], r9d
    inc     eax
    mov     [rdi + rdx*4], eax
    movsxd  rdx, r9d
    mov     eax, [rdi + rdx*4]
    movsxd  rcx, eax
    mov     [rsi + rcx*4], r8d
    inc     eax
    mov     [rdi + rdx*4], eax
    inc     ebx
    jmp     .el
.eld:
    lea     rdi, [rel it5]
    lea     rsi, [rel sv5]
    xor     ecx, ecx
.il:
    cmp     ecx, r12d
    jge     .ild
    mov     eax, [rsi + rcx*4]
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .il
.ild:
    lea     rdi, [rel par5]
    mov     dword [rdi], -1
    lea     rdi, [rel cnt5]
    mov     ecx, 100001
    xor     eax, eax
    rep stosd
    mov     edi, [r15]
    call    kernf
    lea     rdi, [rel cnt5]
    movsxd  rdx, eax
    mov     dword [rdi + rdx*4], 1
    lea     rdi, [rel stk5]
    mov     dword [rdi], 0
    mov     ebp, 1
    xor     r14, r14
.dfs:
    test    ebp, ebp
    jz      .fin
    mov     eax, ebp
    dec     eax
    movsxd  rax, eax
    lea     rdi, [rel stk5]
    mov     r8d, [rdi + rax*4]
    movsxd  r8, r8d
    lea     rdi, [rel it5]
    mov     eax, [rdi + r8*4]
    lea     rsi, [rel sv5]
    mov     ecx, [rsi + r8*4 + 4]
    cmp     eax, ecx
    jl      .child
    mov     edi, [r15 + r8*4]
    call    kernf
    lea     rdi, [rel cnt5]
    movsxd  rdx, eax
    dec     dword [rdi + rdx*4]
    dec     ebp
    jmp     .dfs
.child:
    lea     rdi, [rel it5]
    mov     eax, [rdi + r8*4]
    lea     rsi, [rel adj5]
    movsxd  rcx, eax
    mov     r9d, [rsi + rcx*4]
    inc     eax
    mov     [rdi + r8*4], eax
    lea     rdi, [rel par5]
    mov     ecx, [rdi + r8*4]
    cmp     r9d, ecx
    je      .dfs
    movsxd  rcx, r9d
    mov     [rdi + rcx*4], r8d
    mov     edi, [r15 + rcx*4]
    call    kernf
    lea     rdi, [rel cnt5]
    movsxd  rdx, eax
    movsxd  rax, dword [rdi + rdx*4]
    add     r14, rax
    inc     dword [rdi + rdx*4]
    movsxd  rax, ebp
    lea     rdi, [rel stk5]
    mov     [rdi + rax*4], r9d
    inc     ebp
    jmp     .dfs
.fin:
    mov     rax, r14
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
