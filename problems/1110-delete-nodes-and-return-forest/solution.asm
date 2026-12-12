; LeetCode 1110. Delete Nodes And Return Forest
; struct TreeNode** delNodes(struct TreeNode* root, int* to_delete, int to_deleteSize, int* returnSize)
;
; 后序 dfs(node, isRoot)：节点被删时两个孩子各自成为新森林的根（isRoot=1），返回空；
; 否则递归处理孩子，自己若是根就记进答案。

extern malloc

section .bss
align 4
dn_mark: resb 1005
dn_out:  resq 1005
dn_cnt:  resd 1

section .text
global delNodes
delNodes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13, rsi
    mov     r14d, edx
    mov     r15, rcx

    lea     rdi, [rel dn_mark]
    xor     eax, eax
    mov     ecx, 1005
    rep stosb
    mov     dword [rel dn_cnt], 0

    lea     r8, [rel dn_mark]
    xor     ecx, ecx
.m:
    cmp     ecx, r14d
    jge     .md
    movsxd  rax, ecx
    mov     edx, [r13 + rax*4]
    movsxd  rdx, edx
    mov     byte [r8 + rdx], 1
    inc     ecx
    jmp     .m
.md:
    mov     rdi, r12
    mov     esi, 1
    call    dn_dfs
    mov     ecx, [rel dn_cnt]
    mov     [r15], ecx
    movsxd  rdi, ecx
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     rbx, rax
    lea     rsi, [rel dn_out]
    mov     ecx, [rel dn_cnt]
    xor     edx, edx
.cp:
    cmp     edx, ecx
    jge     .cpd
    movsxd  rax, edx
    mov     r8, [rsi + rax*8]
    mov     [rbx + rax*8], r8
    inc     edx
    jmp     .cp
.cpd:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; struct TreeNode* dn_dfs(struct TreeNode* node, int isRoot)
dn_dfs:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d
    test    rbx, rbx
    jnz     .nz
    jmp     .end
.nz:
    lea     rax, [rel dn_mark]
    movsxd  rcx, dword [rbx]
    cmp     byte [rax + rcx], 0
    je      .keep
    mov     rdi, [rbx + 8]
    mov     esi, 1
    call    dn_dfs
    mov     rdi, [rbx + 16]
    mov     esi, 1
    call    dn_dfs
    xor     r13d, r13d
    jmp     .end
.keep:
    mov     rdi, [rbx + 8]
    xor     esi, esi
    call    dn_dfs
    mov     [rbx + 8], rax
    mov     rdi, [rbx + 16]
    xor     esi, esi
    call    dn_dfs
    mov     [rbx + 16], rax
    test    r12d, r12d
    jz      .noroot
    lea     rax, [rel dn_out]
    mov     ecx, [rel dn_cnt]
    movsxd  rcx, ecx
    mov     [rax + rcx*8], rbx
    inc     dword [rel dn_cnt]
.noroot:
    mov     r13, rbx
.end:
    mov     rax, r13
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits