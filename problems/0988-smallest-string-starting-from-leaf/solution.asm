; LeetCode 988. Smallest String Starting From Leaf
; char* smallestFromLeaf(struct TreeNode* root)
;
; TreeNode: val(0..3) | left(8) | right(16)
; 从根往下 DFS，路径字符存在 path 里；到叶子时把路径逆序写入 tmp 与当前最优串比较。

extern malloc

section .bss
align 8
path: resb 8700
tmp:  resb 8700
best: resb 8700
blen: resd 1

section .text
global smallestFromLeaf
smallestFromLeaf:
    push    rbx
    mov     dword [rel blen], -1
    xor     esi, esi
    call    dfs
    movsxd  rdi, dword [rel blen]
    inc     rdi
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     rdi, rax
    lea     rsi, [rel best]
    movsxd  rcx, dword [rel blen]
    inc     ecx
    rep movsb
    mov     rax, rbx
    pop     rbx
    ret

; dfs(rdi=node, esi=depth)
dfs:
    test    rdi, rdi
    jz      .ret0
    push    rbx
    push    rbp
    push    r12
    push    r13
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel path]
    movsxd  rax, r12d
    mov     edx, [rbx]
    add     edx, 97
    mov     [r13 + rax], dl
    mov     r8, [rbx + 8]
    mov     rbp, [rbx + 16]
    mov     rax, r8
    or      rax, rbp
    jnz     .inner
    mov     ecx, r12d
    inc     ecx
    lea     rsi, [rel path]
    lea     rdi, [rel tmp]
    xor     edx, edx
.rev:
    cmp     edx, ecx
    jge     .revd
    mov     eax, ecx
    dec     eax
    sub     eax, edx
    movsxd  rax, eax
    mov     r10b, [rsi + rax]
    movsxd  rax, edx
    mov     [rdi + rax], r10b
    inc     edx
    jmp     .rev
.revd:
    movsxd  rax, ecx
    mov     byte [rdi + rax], 0
    mov     eax, [rel blen]
    cmp     eax, -1
    je      .take
    cmp     ecx, eax
    jl      .take
    jg      .fin
    lea     rsi, [rel tmp]
    lea     rdi, [rel best]
    xor     edx, edx
.cmp:
    cmp     edx, ecx
    jge     .fin
    movsxd  rax, edx
    mov     r10b, [rsi + rax]
    mov     r11b, [rdi + rax]
    cmp     r10b, r11b
    jb      .take
    ja      .fin
    inc     edx
    jmp     .cmp
.take:
    mov     [rel blen], ecx
    lea     rsi, [rel tmp]
    lea     rdi, [rel best]
    movsxd  rcx, ecx
    inc     rcx
    rep movsb
    jmp     .fin
.inner:
    mov     rdi, r8
    mov     esi, r12d
    inc     esi
    call    dfs
    mov     rdi, rbp
    mov     esi, r12d
    inc     esi
    call    dfs
.fin:
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
.ret0:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits