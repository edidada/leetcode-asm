; 1008. Construct Binary Search Tree from Preorder Traversal
; struct TreeNode *bstFromPreorder(int *preorder, int preorderSize)
; 递归建树：当前元素若小于「上界」就是本子树的根，先 consume 它，
; 左子树上界 = 本节点值，右子树上界沿用传入的 upper。
section .text
global bstFromPreorder

extern calloc

; struct TreeNode *build1008(int *pre, int n, int *pos, int upper)
build1008:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r15, rdi                 ; pre
    mov r13d, esi                ; n
    mov r14, rdx                 ; &pos
    mov [rsp + 4], ecx           ; upper

    mov eax, [r14]
    cmp eax, r13d
    jge .null
    mov edx, [r15 + rax * 4]
    cmp edx, ecx
    jge .null

    mov [rsp + 0], edx           ; val
    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    mov rbx, rax
    mov ecx, [rsp + 0]
    mov [rbx], ecx               ; val
    mov eax, [r14]
    inc eax
    mov [r14], eax               ; pos++

    mov rdi, r15
    mov esi, r13d
    mov rdx, r14
    mov ecx, [rsp + 0]
    call build1008
    mov [rbx + 8], rax           ; left

    mov rdi, r15
    mov esi, r13d
    mov rdx, r14
    mov ecx, [rsp + 4]
    call build1008
    mov [rbx + 16], rax          ; right

    mov rax, rbx
    jmp .out
.null:
    xor eax, eax
.out:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

bstFromPreorder:
    push rbp
    mov rbp, rsp
    push rbx
    sub rsp, 24
    mov dword [rsp + 0], 0       ; pos
    mov rdx, rsp
    mov ecx, 0x7fffffff
    call build1008
    add rsp, 24
    pop rbx
    pop rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
