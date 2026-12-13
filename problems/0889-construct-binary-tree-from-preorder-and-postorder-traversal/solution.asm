; LeetCode 889. Construct Binary Tree from Preorder and Postorder Traversal
default rel
section .text
global constructFromPrePost
extern malloc

; struct TreeNode *build889(int *pre, int preN, int *post, int postN)
build889:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi               ; pre
    mov r13d, esi              ; preN
    mov r14, rdx               ; post
    mov r15d, ecx              ; postN
    mov edi, 24
    call malloc wrt ..plt
    mov rbx, rax
    mov eax, [r12]
    mov [rbx], eax
    mov qword [rbx+8], 0
    mov qword [rbx+16], 0
    cmp r13d, 1
    jle .done
    ; 左子树根 = pre[1]，在 post 中定位
    mov ebp, [r12+4]
    xor ecx, ecx
.find:
    cmp ecx, r15d
    jge .done
    cmp [r14 + rcx*4], ebp
    je .found
    inc ecx
    jmp .find
.found:
    lea eax, [rcx+1]           ; 左子树结点数
    mov [rsp], eax
    lea rdi, [r12+4]
    mov esi, eax
    mov rdx, r14
    mov ecx, eax
    call build889
    mov [rbx+8], rax
    mov eax, [rsp]
    mov ecx, r13d
    dec ecx
    sub ecx, eax               ; 右子树结点数
    jle .done
    mov esi, ecx
    movsxd rdx, eax
    lea rdi, [r12 + rdx*4 + 4]
    lea r8, [r14 + rdx*4]
    mov rdx, r8
    mov ecx, esi
    call build889
    mov [rbx+16], rax
.done:
    mov rax, rbx
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; struct TreeNode *constructFromPrePost(int *preorder, int preorderSize,
;                                       int *postorder, int postorderSize)
constructFromPrePost:
    jmp build889

section .note.GNU-stack noalloc noexec nowrite progbits
