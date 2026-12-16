; 173. Binary Search Tree Iterator
; 结构体：{ struct TreeNode **stk; int top; } —— stk 0、top 8
; 构造时把根到最左叶子的整条链压栈；next 弹出栈顶后，把它右子树的左脊链再压栈。
section .text
global bstIteratorCreate
global bstIteratorNext
global bstIteratorHasNext

extern malloc

; void pushLeft173(BSTIterator *it, struct TreeNode *node)
pushLeft173:
    mov ecx, [rdi + 8]           ; top
    mov rdx, [rdi]               ; stk
.loop:
    test rsi, rsi
    jz .done
    mov [rdx + rcx * 8], rsi
    inc ecx
    mov rsi, [rsi + 8]           ; node->left
    jmp .loop
.done:
    mov [rdi + 8], ecx
    ret

; BSTIterator *bstIteratorCreate(struct TreeNode *root)
bstIteratorCreate:
    push rbx
    push r12
    sub rsp, 8
    mov r12, rdi                 ; root
    mov edi, 16
    call malloc wrt ..plt
    mov rbx, rax
    mov dword [rbx + 8], 0       ; top = 0
    mov edi, 10005 * 8
    call malloc wrt ..plt
    mov [rbx], rax
    mov rdi, rbx
    mov rsi, r12
    call pushLeft173
    mov rax, rbx
    add rsp, 8
    pop r12
    pop rbx
    ret

; int bstIteratorNext(BSTIterator *obj)
bstIteratorNext:
    mov ecx, [rdi + 8]
    dec ecx
    mov [rdi + 8], ecx
    mov rdx, [rdi]
    mov r8, [rdx + rcx * 8]      ; 当前最小节点
    mov eax, [r8]                ; 返回值
    mov rsi, [r8 + 16]           ; 右子树
    mov ecx, [rdi + 8]           ; top（已减一）
.lp:
    test rsi, rsi
    jz .done
    mov [rdx + rcx * 8], rsi
    inc ecx
    mov rsi, [rsi + 8]
    jmp .lp
.done:
    mov [rdi + 8], ecx
    ret

; bool bstIteratorHasNext(BSTIterator *obj)
bstIteratorHasNext:
    mov eax, [rdi + 8]
    test eax, eax
    setne al
    movzx eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits