; LeetCode 655. Print Binary Tree
default rel
section .bss
p655_res: resq 1
p655_col: resq 1
m655: resd 1
n655: resd 1
rsz655: resq 1
rcol655: resq 1
section .text
global printTree
extern malloc

; h655(rdi = 节点) -> eax 高度
h655:
    test rdi, rdi
    jnz .n
    xor eax, eax
    ret
.n:
    push rbx
    push r12
    sub rsp, 8
    mov rbx, rdi
    mov rdi, [rbx+8]
    call h655
    mov r12d, eax
    mov rdi, [rbx+16]
    call h655
    cmp eax, r12d
    jge .m
    mov eax, r12d
.m:
    inc eax
    add rsp, 8
    pop r12
    pop rbx
    ret

; itoa655(edi = 值, rsi = 缓冲区)
itoa655:
    mov r8, rsi
    mov eax, edi
    test eax, eax
    jns .pos
    mov byte [r8], '-'
    inc r8
    neg eax
.pos:
    xor r9d, r9d
    mov ecx, 10
.dl:
    xor edx, edx
    div ecx
    add edx, '0'
    mov [r8+r9], dl
    inc r9d
    test eax, eax
    jnz .dl
    xor ecx, ecx
    mov edx, r9d
    dec edx
.rv:
    cmp ecx, edx
    jge .rvd
    mov al, [r8+rcx]
    mov r10b, [r8+rdx]
    mov [r8+rcx], r10b
    mov [r8+rdx], al
    inc ecx
    dec edx
    jmp .rv
.rvd:
    mov byte [r8+r9], 0
    ret

; fill655(rdi = 节点, esi = 行, edx = lo, ecx = hi)
fill655:
    test rdi, rdi
    jz .null
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov rbx, rdi
    mov ebp, esi
    mov r12d, edx
    mov r13d, ecx
    mov eax, r12d
    add eax, r13d
    sar eax, 1
    mov r14d, eax
    mov rdx, [rel p655_res]
    mov rdx, [rdx+rbp*8]
    mov r15, [rdx+r14*8]
    mov edi, [rbx]
    mov rsi, r15
    call itoa655
    mov rdi, [rbx+8]
    mov esi, ebp
    inc esi
    mov edx, r12d
    mov ecx, r14d
    dec ecx
    call fill655
    mov rdi, [rbx+16]
    mov esi, ebp
    inc esi
    mov edx, r14d
    inc edx
    mov ecx, r13d
    call fill655
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
.null:
    ret

; printTree(rdi = root, rsi = returnSize, rdx = returnColumnSizes)
printTree:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov [rel rsz655], rsi
    mov [rel rcol655], rdx
    mov rdi, r12
    call h655
    mov [rel m655], eax
    mov ecx, eax
    mov eax, 1
    shl eax, cl
    dec eax
    mov [rel n655], eax
    mov edi, [rel m655]
    shl rdi, 3
    call malloc wrt ..plt
    mov [rel p655_res], rax
    mov edi, [rel m655]
    shl rdi, 2
    call malloc wrt ..plt
    mov [rel p655_col], rax
    xor r13d, r13d
.row:
    cmp r13d, [rel m655]
    jge .rowd
    mov edi, [rel n655]
    shl rdi, 3
    call malloc wrt ..plt
    mov rdx, [rel p655_res]
    mov [rdx+r13*8], rax
    mov r14, rax
    mov rdx, [rel p655_col]
    mov eax, [rel n655]
    mov [rdx+r13*4], eax
    xor r15d, r15d
.cell:
    cmp r15d, [rel n655]
    jge .celld
    mov edi, 12
    call malloc wrt ..plt
    mov byte [rax], 0
    mov [r14+r15*8], rax
    inc r15d
    jmp .cell
.celld:
    inc r13d
    jmp .row
.rowd:
    mov rdi, r12
    xor esi, esi
    xor edx, edx
    mov ecx, [rel n655]
    dec ecx
    call fill655
    mov rdx, [rel rsz655]
    mov eax, [rel m655]
    mov [rdx], eax
    mov rdx, [rel rcol655]
    mov rax, [rel p655_col]
    mov [rdx], rax
    mov rax, [rel p655_res]
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits