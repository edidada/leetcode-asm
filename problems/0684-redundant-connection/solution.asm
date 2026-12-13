; LeetCode 684. Redundant Connection
default rel
section .bss
parent684: resd 1024
section .text
global findRedundantConnection

; int *findRedundantConnection(int **edges, int edgesSize, int *edgesColSize)
; 并查集按顺序加边，第一条两端已连通的边就是答案（无向图加它必成环）。
findRedundantConnection:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 16
    mov r12, rdi
    mov r13d, esi
    lea r14, [rel parent684]
    xor ecx, ecx
.init:
    cmp ecx, r13d
    jg .inited
    mov [r14 + rcx*4], ecx
    inc ecx
    jmp .init
.inited:
    xor ebx, ebx
.loop:
    cmp ebx, r13d
    jge .none
    mov rax, [r12 + rbx*8]
    mov r15d, [rax]
    mov edx, [rax + 4]
    mov [rsp], edx
    mov rdi, r14
    mov esi, r15d
    call find684
    mov r15d, eax
    mov rdi, r14
    mov esi, [rsp]
    call find684
    cmp eax, r15d
    je .hit
    mov [r14 + r15*4], eax
    inc ebx
    jmp .loop
.hit:
    mov rax, [r12 + rbx*8]
    jmp .out
.none:
    xor eax, eax
.out:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

find684:
    mov eax, [rdi + rsi*4]
    cmp eax, esi
    je .done
    mov esi, eax
    jmp find684
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits