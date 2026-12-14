; LeetCode 558. Logical OR of Two Binary Grids Represented as Quad-Trees
default rel
section .text
global quadTreeOr
extern malloc

; quadTreeOr(rdi = q1, rsi = q2) -> rax = 结果树
quadTreeOr:
    push rbx
    push r12
    sub rsp, 8
    mov rbx, rdi
    mov r12, rsi
    cmp dword [rbx+4], 1
    jne .intern1
    cmp dword [rbx], 1
    je .retq1
    mov rax, r12
    jmp .ret
.intern1:
    cmp dword [r12+4], 1
    jne .both
    cmp dword [r12], 1
    je .retq2
    mov rax, rbx
    jmp .ret
.both:
    mov edi, 48
    call malloc wrt ..plt
    mov [rsp], rax
    mov dword [rax], 1
    mov dword [rax+4], 0
    mov qword [rax+40], 0
    mov rdi, [rbx+8]
    mov rsi, [r12+8]
    call quadTreeOr
    mov rcx, [rsp]
    mov [rcx+8], rax
    mov rdi, [rbx+16]
    mov rsi, [r12+16]
    call quadTreeOr
    mov rcx, [rsp]
    mov [rcx+16], rax
    mov rdi, [rbx+24]
    mov rsi, [r12+24]
    call quadTreeOr
    mov rcx, [rsp]
    mov [rcx+24], rax
    mov rdi, [rbx+32]
    mov rsi, [r12+32]
    call quadTreeOr
    mov rcx, [rsp]
    mov [rcx+32], rax
    mov rax, [rsp]
    jmp .ret
.retq1:
    mov rax, rbx
    jmp .ret
.retq2:
    mov rax, r12
.ret:
    add rsp, 8
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
