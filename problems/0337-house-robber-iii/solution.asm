; LeetCode 337. House Robber III
; int rob3(struct TreeNode *root)
; 树形 DP，返回 (最优值, 抢本结点的值)。
;
; System V AMD64 ABI: rdi = root

default rel

section .text
global rob3
rob3:
    push    rbx
    call    rob_tree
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
    mov     ebp, eax
    mov     r12d, edx
    mov     rdi, qword [rbx + 16]
    call    rob_tree
    mov     ecx, dword [rbx]
    add     ecx, r12d
    add     ecx, edx
    mov     r8d, ebp
    add     r8d, eax
    mov     eax, r8d
    cmp     ecx, eax
    jle     .out
    mov     eax, ecx
.out:
    mov     edx, ecx
    pop     r12
    pop     rbp
    pop     rbx
    ret
.null:
    xor     eax, eax
    xor     edx, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
