; 1038. Binary Search Tree to Greater Sum Tree
; struct TreeNode *bstToGst(struct TreeNode *root)
; 反向中序（右 → 根 → 左）累加：每访问一个节点就把自己的值累加进 acc，再把 acc 写回节点，
; 于是节点新值 = 原树中所有 >= 它的值之和。
section .text
global bstToGst

; void gst1038(struct TreeNode *r, int *acc)
gst1038:
    push rbx
    push r12
    sub rsp, 8
    mov rbx, rdi
    mov r12, rsi
    test rbx, rbx
    jz .null

    mov rdi, [rbx + 16]          ; right
    mov rsi, r12
    call gst1038

    mov eax, [r12]
    add eax, [rbx]
    mov [r12], eax
    mov [rbx], eax               ; node->val = acc

    mov rdi, [rbx + 8]           ; left
    mov rsi, r12
    call gst1038
.null:
    add rsp, 8
    pop r12
    pop rbx
    ret

bstToGst:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov dword [rsp + 0], 0       ; acc
    mov rax, rdi                 ; 保存 root
    mov [rsp + 8], rax
    mov rsi, rsp
    call gst1038
    mov rax, [rsp + 8]
    add rsp, 16
    pop rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
