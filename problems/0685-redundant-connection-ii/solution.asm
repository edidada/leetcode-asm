; LeetCode 685. Redundant Connection II
default rel
section .bss
par685: resd 1005
r685: resd 1
c685: resd 1005
section .text
global findRedundantDirectedConnection
extern malloc

; find685(edi = x) -> eax 根
find685:
.l:
    mov eax, edi
    movsxd rax, eax
    lea rdx, [rel par685]
    mov eax, [rdx+rax*4]
    cmp eax, edi
    je .d
    mov edi, eax
    jmp .l
.d:
    ret

; uni685(edi = a, esi = b) -> eax 1 成环 / 0 合并成功
uni685:
    push rbx
    push r12
    sub rsp, 8
    mov r12d, esi
    call find685
    mov ebx, eax
    mov edi, r12d
    call find685
    cmp eax, ebx
    je .cyc
    lea rdx, [rel par685]
    movsxd rcx, eax
    mov [rdx+rcx*4], ebx
    xor eax, eax
    jmp .ret
.cyc:
    mov eax, 1
.ret:
    add rsp, 8
    pop r12
    pop rbx
    ret

; findRedundantDirectedConnection(rdi = edges, esi = n, rdx = colSize, rcx = returnSize) -> rax
findRedundantDirectedConnection:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    mov r13d, esi
    mov [rsp+8], rcx
    ; firstEdge[] = -1
    lea rdi, [rel c685]
    mov ecx, 1005
    mov eax, -1
    rep stosd
    xor ebx, ebx          ; i
    xor r14d, r14d        ; c1
    mov r15d, -1          ; c2
.sc:
    cmp ebx, r13d
    jge .scd
    mov rax, [r12+rbx*8]
    movsxd rcx, ebx
    mov eax, [rax+4]
    movsxd rdx, eax
    lea r8, [rel c685]
    mov edi, [r8+rdx*4]
    cmp edi, -1
    je .first
    mov r14d, edi
    mov r15d, ebx
    jmp .next
.first:
    mov [r8+rdx*4], ebx
.next:
    inc ebx
    jmp .sc
.scd:
    ; 初始化并查集
    lea rdi, [rel par685]
    xor eax, eax
    mov ecx, 1005
    xor edx, edx
.init:
    mov [rdi], edx
    add rdi, 4
    inc edx
    dec ecx
    jnz .init
    cmp r15d, -1
    je .purecycle
    ; 尝试跳过 c2
    xor ebx, ebx
.ub:
    cmp ebx, r13d
    jge .noCyc
    cmp ebx, r15d
    je .ubn
    mov rax, [r12+rbx*8]
    mov edi, [rax]
    mov esi, [rax+4]
    call uni685
    test eax, eax
    jz .ubn
    ; 跳过 c2 仍成环 -> 答案为 c1
    mov ebx, r14d
    jmp .answer
.ubn:
    inc ebx
    jmp .ub
.noCyc:
    mov ebx, r15d
    jmp .answer
.purecycle:
    xor ebx, ebx
.pc:
    cmp ebx, r13d
    jge .answer
    mov rax, [r12+rbx*8]
    mov edi, [rax]
    mov esi, [rax+4]
    call uni685
    test eax, eax
    jnz .answer
    inc ebx
    jmp .pc
.answer:
    mov edi, 8
    call malloc wrt ..plt
    mov rax, [r12+rbx*8]
    mov ecx, [rax]
    mov [rdi], ecx
    mov ecx, [rax+4]
    mov [rdi+4], ecx
    mov rax, [rsp+8]
    mov dword [rax], 2
    mov rax, rdi
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
