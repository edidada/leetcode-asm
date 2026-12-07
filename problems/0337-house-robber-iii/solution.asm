; LeetCode 337. House Robber III
; int rob3(struct TreeNode *root)
; 树形 DP，每个结点返回两个量：
;   g(n) = 子树最优值，且 n 未被抢（孩子自由）
;   f(n) = 子树最优值（不限制 n）
;   g(n) = f(l) + f(r)
;   f(n) = max( n.val + g(l) + g(r), g(n) )
; 返回 (g, f) = (eax, edx)，根结点取 f。
;
; System V AMD64 ABI: rdi = root

default rel

section .text
global rob3
rob3:
    push    rbx
    call    rob_tree
    mov     eax, edx            ; 根结点取 f
    pop     rbx
    ret

rob_tree:
    test    rdi, rdi
    jz      .null
    push    rbx
    push    rbp
    push    r12
    mov     rbx, rdi
    mov     rdi, qword [rbx + 8]
    call    rob_tree
    mov     ebp, edx            ; fL
    mov     r12d, eax           ; gL
    mov     rdi, qword [rbx + 16]
    call    rob_tree
    mov     ecx, dword [rbx]
    add     ecx, r12d
    add     ecx, eax            ; rob = val + gL + gR
    mov     r8d, ebp
    add     r8d, edx            ; g = fL + fR
    mov     edx, r8d            ; f 候选
    cmp     ecx, edx
    jle     .out
    mov     edx, ecx
.out:
    mov     eax, r8d
    pop     r12
    pop     rbp
    pop     rbx
    ret
.null:
    xor     eax, eax
    xor     edx, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
