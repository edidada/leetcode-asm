; LeetCode 889. Construct Binary Tree from Preorder and Postorder Traversal
default rel
section .text
global constructFromPrePost
extern malloc

; struct TreeNode *constructFromPrePost(int *preorder, int preorderSize,
;                                       int *postorder, int postorderSize)
constructFromPrePost:
    ; rdi = 前序起点, rsi = 后序起点, edx = 段长
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi               ; pre
    mov r13, rsi               ; post
    mov r14d, edx              ; len
    test r14d, r14d
    jz .null
    mov edi, 24
    call malloc wrt ..plt
    mov r15, rax
    mov eax, [r12]
    mov [r15], eax             ; val
    mov qword [r15+8], 0
    mov qword [r15+16], 0
    cmp r14d, 1
    je .ret
    ; 在后序段里找 pre[1] 的位置，得到左子树结点数
    xor ebx, ebx
.scan:
    mov eax, [r13 + rbx*4]
    cmp eax, [r12+4]
    je .found
    inc ebx
    jmp .scan
.found:
    inc ebx                    ; leftLen = 下标 + 1
    ; left = build(pre+4, post, leftLen)
    lea rdi, [r12+4]
    mov rsi, r13
    mov edx, ebx
    call constructFromPrePost
    mov [r15+8], rax
    ; right 段长
    mov ebp, r14d
    sub ebp, 1
    sub ebp, ebx               ; len-1-leftLen
    test ebp, ebp
    jle .ret
    lea rdi, [r12 + rbx*4 + 4]
    lea rsi, [r13 + rbx*4]
    mov edx, ebp
    call constructFromPrePost
    mov [r15+16], rax
.ret:
    mov rax, r15
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret
.null:
    xor eax, eax
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits