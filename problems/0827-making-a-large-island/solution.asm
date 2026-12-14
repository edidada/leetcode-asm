; LeetCode 827. Making A Large Island
default rel
section .bss
par827: resd 250005
sz827:  resd 250005
section .text
global largestIsland

; find827(edi = x) -> eax 根（路径减半）
find827:
.l:
    lea rdx, [rel par827]
    movsxd rax, edi
    mov eax, [rdx+rax*4]
    cmp eax, edi
    je .d
    movsxd rcx, eax
    mov ecx, [rdx+rcx*4]
    movsxd r8, edi
    mov [rdx+r8*4], ecx
    mov edi, ecx
    jmp .l
.d:
    ret

; uni827(edi = a, esi = b)
uni827:
    push rbx
    push r12
    sub rsp, 8
    mov r12d, esi
    call find827
    mov ebx, eax
    mov edi, r12d
    call find827
    cmp eax, ebx
    je .ret
    lea rcx, [rel sz827]
    movsxd rdx, eax
    movsxd r8, ebx
    mov r9d, [rcx+rdx*4]
    mov r10d, [rcx+r8*4]
    cmp r9d, r10d
    jbe .bBig
    lea rdi, [rel par827]
    mov [rdi+r8*4], eax
    add [rcx+rdx*4], r10d
    jmp .ret
.bBig:
    lea rdi, [rel par827]
    mov [rdi+rdx*4], ebx
    add [rcx+r8*4], r9d
.ret:
    add rsp, 8
    pop r12
    pop rbx
    ret

; largestIsland(rdi = grid, esi = n, rdx = colSize) -> eax
largestIsland:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov r12, rdi
    mov r13d, esi
    mov eax, r13d
    imul eax, eax
    mov [rsp+8], eax
    xor ebx, ebx
    lea r14, [rel par827]
    lea r15, [rel sz827]
.ini:
    cmp ebx, [rsp+8]
    jge .uni
    mov [r14+rbx*4], ebx
    mov dword [r15+rbx*4], 1
    inc ebx
    jmp .ini
.uni:
    xor ebp, ebp
.ur:
    cmp ebp, r13d
    jge .scan
    xor ebx, ebx
.uc:
    cmp ebx, r13d
    jge .urn
    mov rax, [r12+rbp*8]
    movsxd rcx, ebx
    cmp dword [rax+rcx*4], 1
    jne .ucn
    mov edi, ebp
    imul edi, r13d
    add edi, ebx
    mov eax, ebx
    inc eax
    cmp eax, r13d
    jge .down
    mov rdx, [r12+rbp*8]
    movsxd rcx, eax
    cmp dword [rdx+rcx*4], 1
    jne .down
    mov esi, ebp
    imul esi, r13d
    add esi, ebx
    inc esi
    call uni827
.down:
    mov eax, ebp
    inc eax
    cmp eax, r13d
    jge .ucn
    mov rdx, [r12+rax*8]
    movsxd rcx, ebx
    cmp dword [rdx+rcx*4], 1
    jne .ucn
    mov edi, ebp
    imul edi, r13d
    add edi, ebx
    mov esi, edi
    add esi, r13d
    call uni827
.ucn:
    inc ebx
    jmp .uc
.urn:
    inc ebp
    jmp .ur
.scan:
    mov dword [rsp+16], 0
    xor ebp, ebp
.sr:
    cmp ebp, r13d
    jge .sr3
    xor ebx, ebx
.sc:
    cmp ebx, r13d
    jge .srn
    mov rax, [r12+rbp*8]
    movsxd rcx, ebx
    cmp dword [rax+rcx*4], 1
    jne .zero
    mov edi, ebp
    imul edi, r13d
    add edi, ebx
    call find827
    movsxd rdx, eax
    mov ecx, [r15+rdx*4]
    cmp ecx, [rsp+16]
    jle .scn
    mov [rsp+16], ecx
    jmp .scn
.zero:
    mov dword [rsp+40], 0
    ; 上邻
    mov eax, ebp
    dec eax
    cmp eax, 0
    jl .zdown
    mov rdx, [r12+rax*8]
    movsxd rcx, ebx
    cmp dword [rdx+rcx*4], 1
    jne .zdown
    mov edi, ebp
    imul edi, r13d
    add edi, ebx
    sub edi, r13d
    call find827
    lea rdx, [rsp+24]
    xor ecx, ecx
.du1:
    cmp ecx, [rsp+40]
    jge .nu1
    mov r8d, [rdx+rcx*4]
    cmp r8d, eax
    je .zdown
    inc ecx
    jmp .du1
.nu1:
    movsxd rcx, dword [rsp+40]
    mov [rdx+rcx*4], eax
    inc dword [rsp+40]
.zdown:
    mov eax, ebp
    inc eax
    cmp eax, r13d
    jge .zleft
    mov rdx, [r12+rax*8]
    movsxd rcx, ebx
    cmp dword [rdx+rcx*4], 1
    jne .zleft
    mov edi, ebp
    imul edi, r13d
    add edi, ebx
    add edi, r13d
    call find827
    lea rdx, [rsp+24]
    xor ecx, ecx
.du2:
    cmp ecx, [rsp+40]
    jge .nu2
    mov r8d, [rdx+rcx*4]
    cmp r8d, eax
    je .zleft
    inc ecx
    jmp .du2
.nu2:
    movsxd rcx, dword [rsp+40]
    mov [rdx+rcx*4], eax
    inc dword [rsp+40]
.zleft:
    mov eax, ebx
    dec eax
    cmp eax, 0
    jl .zright
    mov rdx, [r12+rbp*8]
    movsxd rcx, eax
    cmp dword [rdx+rcx*4], 1
    jne .zright
    mov edi, ebp
    imul edi, r13d
    add edi, ebx
    dec edi
    call find827
    lea rdx, [rsp+24]
    xor ecx, ecx
.du3:
    cmp ecx, [rsp+40]
    jge .nu3
    mov r8d, [rdx+rcx*4]
    cmp r8d, eax
    je .zright
    inc ecx
    jmp .du3
.nu3:
    movsxd rcx, dword [rsp+40]
    mov [rdx+rcx*4], eax
    inc dword [rsp+40]
.zright:
    mov eax, ebx
    inc eax
    cmp eax, r13d
    jge .zsum
    mov rdx, [r12+rbp*8]
    movsxd rcx, eax
    cmp dword [rdx+rcx*4], 1
    jne .zsum
    mov edi, ebp
    imul edi, r13d
    add edi, ebx
    inc edi
    call find827
    lea rdx, [rsp+24]
    xor ecx, ecx
.du4:
    cmp ecx, [rsp+40]
    jge .nu4
    mov r8d, [rdx+rcx*4]
    cmp r8d, eax
    je .zsum
    inc ecx
    jmp .du4
.nu4:
    movsxd rcx, dword [rsp+40]
    mov [rdx+rcx*4], eax
    inc dword [rsp+40]
.zsum:
    mov ecx, 1
    xor edx, edx
.zs:
    cmp edx, [rsp+40]
    jge .zdone
    lea r8, [rsp+24]
    mov eax, [r8+rdx*4]
    movsxd rax, eax
    add ecx, [r15+rax*4]
    inc edx
    jmp .zs
.zdone:
    cmp ecx, [rsp+16]
    jle .scn
    mov [rsp+16], ecx
.scn:
    inc ebx
    jmp .sc
.srn:
    inc ebp
    jmp .sr
.sr3:
    mov eax, [rsp+16]
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
