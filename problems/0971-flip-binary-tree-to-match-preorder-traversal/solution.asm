; LeetCode 971. Flip Binary Tree To Match Preorder Traversal
default rel
section .bss
idx971:  resd 1
ok971:   resd 1
cnt971:  resd 1
out971:  resd 128
empty971: resd 1
section .text
global flipMatchVoyage
extern malloc

; int *flipMatchVoyage(struct TreeNode *root, int *voyage, int voyageSize,
;                      int *returnSize)
flipMatchVoyage:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi               ; root
    mov r13, rsi               ; voyage
    mov r14d, edx              ; voyageSize
    mov [rsp], rcx             ; returnSize
    mov dword [rel idx971], 0
    mov dword [rel ok971], 1
    mov dword [rel cnt971], 0
    mov rdi, r12
    call dfs971
    cmp dword [rel ok971], 0
    jne .good
    mov rcx, [rsp]
    mov dword [rcx], 0
    lea rax, [rel empty971]
    jmp .out
.good:
    mov eax, [rel cnt971]
    mov rcx, [rsp]
    mov [rcx], eax
    mov edi, eax
    shl rdi, 2
    test rdi, rdi
    jnz .alloc
    mov edi, 4
.alloc:
    call malloc wrt ..plt
    mov r15, rax
    xor ecx, ecx
.copy:
    cmp ecx, [rel cnt971]
    jge .done
    lea rdi, [rel out971]
    mov edx, [rdi + rcx*4]
    mov [r15 + rcx*4], edx
    inc ecx
    jmp .copy
.done:
    mov rax, r15
.out:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; dfs971(node)；用 r12/r13/r14 全局寄存器（由调用者保存）
dfs971:
    push rbx
    test rdi, rdi
    jz .ret
    cmp dword [rel ok971], 0
    je .ret
    mov eax, [rel idx971]
    cmp eax, r14d
    jge .bad
    mov edx, [rdi]
    cmp edx, [r13 + rax*4]
    jne .bad
    inc eax
    mov [rel idx971], eax
    ; 若左孩子存在且与下一个前序元素不符，则必须翻转
    mov rbx, [rdi+8]
    test rbx, rbx
    jz .plain
    cmp eax, r14d
    jge .plain
    mov edx, [rbx]
    cmp edx, [r13 + rax*4]
    je .plain
    ; 记录翻转
    mov ecx, [rel cnt971]
    mov edx, [rdi]
    lea rdi, [rel out971]
    mov [rdi + rcx*4], edx
    inc ecx
    mov [rel cnt971], ecx
    mov rbx, rdi
    mov rdi, [rbx+16]          ; 先右
    call dfs971
    mov rdi, [rbx+8]           ; 再左
    call dfs971
    jmp .ret
.plain:
    mov rbx, rdi
    mov rdi, [rbx+8]
    call dfs971
    mov rdi, [rbx+16]
    call dfs971
    jmp .ret
.bad:
    mov dword [rel ok971], 0
.ret:
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits