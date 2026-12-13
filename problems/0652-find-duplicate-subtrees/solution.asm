; LeetCode 652. Find Duplicate Subtrees
default rel
section .bss
kL652: resd 16384
kV652: resd 16384
kR652: resd 16384
id652: resd 16384
cnt652: resd 16384
used652: resb 16384
gid652: resd 1
rc652: resd 1
rsz652: resq 1
res652: resq 5005
section .text
global findDuplicateSubtrees
extern malloc

; dfs652(rdi = 节点) -> eax = 该子树编号（空树为 0）
dfs652:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov rbx, rdi
    test rbx, rbx
    jnz .nn
    xor eax, eax
    jmp .ret
.nn:
    mov rdi, [rbx+8]
    call dfs652
    mov r12d, eax
    mov rdi, [rbx+16]
    call dfs652
    mov r13d, eax
    mov r14d, [rbx]
    ; 哈希槽
    mov eax, r12d
    imul eax, eax, 31
    add eax, r14d
    imul eax, eax, 31
    add eax, r13d
    and eax, 16383
    mov r15d, eax
.probe:
    lea rdx, [rel used652]
    cmp byte [rdx+r15], 0
    je .ins
    lea rdx, [rel kL652]
    cmp dword [rdx+r15*4], r12d
    jne .next
    lea rdx, [rel kV652]
    cmp dword [rdx+r15*4], r14d
    jne .next
    lea rdx, [rel kR652]
    cmp dword [rdx+r15*4], r13d
    jne .next
    lea rdx, [rel cnt652]
    inc dword [rdx+r15*4]
    mov eax, [rdx+r15*4]
    cmp eax, 2
    jne .got
    mov rdx, [rel rsz652]
    mov ecx, [rel rc652]
    lea rdx, [rel res652]
    mov [rdx+rcx*8], rbx
    inc ecx
    mov [rel rc652], ecx
.got:
    lea rdx, [rel id652]
    mov eax, [rdx+r15*4]
    jmp .ret
.next:
    inc r15d
    and r15d, 16383
    jmp .probe
.ins:
    lea rdx, [rel used652]
    mov byte [rdx+r15], 1
    lea rdx, [rel kL652]
    mov [rdx+r15*4], r12d
    lea rdx, [rel kV652]
    mov [rdx+r15*4], r14d
    lea rdx, [rel kR652]
    mov [rdx+r15*4], r13d
    lea rdx, [rel gid652]
    mov eax, [rdx]
    inc eax
    mov [rdx], eax
    lea rdx, [rel id652]
    mov [rdx+r15*4], eax
    lea rdx, [rel cnt652]
    mov dword [rdx+r15*4], 1
.ret:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; findDuplicateSubtrees(rdi = root, rsi = returnSize) -> rax = TreeNode**
findDuplicateSubtrees:
    push rbx
    push r12
    sub rsp, 8
    mov rbx, rdi
    mov [rel rsz652], rsi
    lea rdi, [rel used652]
    xor eax, eax
    mov ecx, 16384
    rep stosb
    lea rdi, [rel cnt652]
    xor eax, eax
    mov ecx, 16384
    rep stosd
    mov dword [rel gid652], 0
    mov dword [rel rc652], 0
    mov rdi, rbx
    call dfs652
    mov rdx, [rel rsz652]
    mov eax, [rel rc652]
    mov [rdx], eax
    lea rax, [rel res652]
    add rsp, 8
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits