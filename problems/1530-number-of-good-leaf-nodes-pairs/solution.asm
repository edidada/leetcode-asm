; LeetCode 1530. Number of Good Leaf Nodes Pairs
; int countPairs(struct TreeNode* root, int distance)
;
; 后序 DFS：每个子树返回"到该节点深度 <= distance 的叶子深度列表"，
; 合并左右列表时统计跨子树的合法点对。

section .bss
ans30: resd 4

section .text
global countPairs
countPairs:
    push    rbx
    mov     dword [rel ans30], 0
    lea     rdx, [rel bufroot30]
    call    dfs30
    mov     eax, [rel ans30]
    pop     rbx
    ret

section .bss
bufroot30: resd 16

section .text
; rdi = node, esi = distance, rdx = 输出缓冲 -> eax = 个数
dfs30:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 128

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx

    mov     rax, [rbx+8]
    mov     rdx, [rbx+16]
    or      rax, rdx
    jnz     .internal
    mov     dword [r13], 0
    mov     eax, 1
    jmp     .ret
.internal:
    xor     r14d, r14d               ; A 个数
    xor     r15d, r15d               ; B 个数
    mov     rdi, [rbx+8]
    test    rdi, rdi
    jz      .nr
    mov     esi, r12d
    lea     rdx, [rsp]
    call    dfs30
    mov     r14d, eax
.nr:
    mov     rdi, [rbx+16]
    test    rdi, rdi
    jz      .nb
    mov     esi, r12d
    lea     rdx, [rsp+64]
    call    dfs30
    mov     r15d, eax
.nb:
    xor     ecx, ecx
.pa:
    cmp     ecx, r14d
    jge     .pad
    movsxd  rax, ecx
    mov     r8d, [rsp + rax*4]
    xor     edx, edx
.pb:
    cmp     edx, r15d
    jge     .pbn
    movsxd  rax, edx
    mov     r9d, [rsp + 64 + rax*4]
    mov     eax, r8d
    add     eax, r9d
    add     eax, 2
    cmp     eax, r12d
    jg      .pbn2
    inc     dword [rel ans30]
.pbn2:
    inc     edx
    jmp     .pb
.pbn:
    inc     ecx
    jmp     .pa
.pad:
    xor     r8d, r8d
    xor     ecx, ecx
.ma:
    cmp     ecx, r14d
    jge     .mad
    movsxd  rax, ecx
    mov     r9d, [rsp + rax*4]
    inc     r9d
    cmp     r9d, r12d
    jg      .man
    movsxd  rax, r8d
    mov     [r13 + rax*4], r9d
    inc     r8d
.man:
    inc     ecx
    jmp     .ma
.mad:
    xor     ecx, ecx
.mb:
    cmp     ecx, r15d
    jge     .mbd
    movsxd  rax, ecx
    mov     r9d, [rsp + 64 + rax*4]
    inc     r9d
    cmp     r9d, r12d
    jg      .mbn
    movsxd  rax, r8d
    mov     [r13 + rax*4], r9d
    inc     r8d
.mbn:
    inc     ecx
    jmp     .mb
.mbd:
    mov     eax, r8d
.ret:
    add     rsp, 128
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
