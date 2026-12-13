; 0654 最大二叉树
; struct TreeNode *constructMaximumBinaryTree(int *nums, int numsSize)
default rel
global constructMaximumBinaryTree
extern malloc

section .text
constructMaximumBinaryTree:
    mov rdi, rdi
    mov edx, esi
    dec edx
    xor esi, esi
    jmp build654

; rdi = nums, esi = l, edx = r -> rax
build654:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    cmp esi, edx
    jg .null
    mov r13d, esi
    mov r14d, edx
    mov r12, rdi
    mov ebx, esi
    mov ebp, esi
.mx:
    inc ebp
    cmp ebp, r14d
    jg .got
    mov eax, [r12 + rbp*4]
    cmp eax, [r12 + rbx*4]
    jle .mx
    mov ebx, ebp
    jmp .mx
.got:
    mov edi, 24
    call malloc wrt ..plt
    mov r15, rax
    mov ecx, [r12 + rbx*4]
    mov [r15], ecx
    mov rdi, r12
    mov esi, r13d
    lea edx, [rbx-1]
    call build654
    mov [r15+8], rax
    mov rdi, r12
    lea esi, [rbx+1]
    mov edx, r14d
    call build654
    mov [r15+16], rax
    mov rax, r15
    jmp .ret
.null:
    xor eax, eax
.ret:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits