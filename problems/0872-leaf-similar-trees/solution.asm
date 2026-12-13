; LeetCode 872. Leaf-Similar Trees
; bool leafSimilar(struct TreeNode *root1, struct TreeNode *root2)
;
; 分别 DFS 收集两棵树的叶子值序列，再逐项比较。

default rel

section .bss
leafA872: resd 256
leafB872: resd 256
cur872:   resq 1
cnt872:   resd 1
cntA872:  resd 1
cntB872:  resd 1

section .text

global leafSimilar
leafSimilar:
    push    rbx
    mov     rbx, rsi
    lea     rax, [leafA872]
    mov     [cur872], rax
    mov     dword [cnt872], 0
    call    .collect
    mov     eax, [cnt872]
    mov     [cntA872], eax
    mov     rdi, rbx
    lea     rax, [leafB872]
    mov     [cur872], rax
    mov     dword [cnt872], 0
    call    .collect
    mov     eax, [cnt872]
    mov     [cntB872], eax
    cmp     eax, [cntA872]
    jne     .no
    lea     r8, [leafA872]
    lea     r9, [leafB872]
    xor     ecx, ecx
.cmp:
    cmp     ecx, eax
    jge     .yes
    mov     edx, [r8 + rcx*4]
    cmp     edx, [r9 + rcx*4]
    jne     .no
    inc     ecx
    jmp     .cmp
.yes:
    mov     eax, 1
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     rbx
    ret
.collect:
    test    rdi, rdi
    jz      .r
    mov     rax, [rdi + 8]
    or      rax, [rdi + 16]
    jnz     .rec
    mov     r8, [cur872]
    mov     eax, [cnt872]
    mov     edx, [rdi]
    mov     [r8 + rax*4], edx
    inc     eax
    mov     [cnt872], eax
    ret
.rec:
    push    rdi
    mov     rdi, [rdi + 8]
    call    .collect
    pop     rdi
    mov     rdi, [rdi + 16]
    call    .collect
.r:
    ret
