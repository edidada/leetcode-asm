; LeetCode 1973. Count Nodes Equal to Sum of Descendants
; int equalToDescendants(struct TreeNode *root)
; 后序遍历：递归返回子树所有节点值之和，若当前节点的值等于左右子树
; 返回值之和，则计数加一。TreeNode 布局：val @0, left @8, right @16。
;
; System V AMD64 ABI: rdi = root, 返回值 eax

default rel

section .bss
eq_count: resd 1

section .text
global equalToDescendants
equalToDescendants:
    mov     dword [rel eq_count], 0
    sub     rsp, 8
    call    desc_sum
    add     rsp, 8
    mov     eax, dword [rel eq_count]
    ret

; long long desc_sum(struct TreeNode *node)
; 返回以 node 为根的子树节点值之和（空树为 0）
desc_sum:
    test    rdi, rdi
    jz      .zero

    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi

    mov     rdi, qword [rbx + 8]
    call    desc_sum
    mov     r12, rax                ; 左子树和

    mov     rdi, qword [rbx + 16]
    call    desc_sum
    mov     r13, rax                ; 右子树和

    add     r13, r12                ; 后代节点值之和
    movsxd  rax, dword [rbx]
    cmp     rax, r13
    jne     .no_count
    inc     dword [rel eq_count]
.no_count:
    add     rax, r13               ; 子树和 = 当前值 + 后代和

    pop     r13
    pop     r12
    pop     rbx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
