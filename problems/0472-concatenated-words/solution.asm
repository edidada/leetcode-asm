global findAllConcatenatedWordsInADict
extern strlen
extern strncmp

section .bss
htm472: resq 140003
htn472: resd 140003
hti472: resd 140003
htu472: resb 140003
wb472:  resq 1
ph472:  resq 1005
pw472:  resq 1005
dp472:  resb 1005
res472: resq 10005

section .text
h472:
    xor rax, rax
    mov rcx, 131
.l:
    movzx edx, byte [rdi]
    test dl, dl
    jz .d
    imul rax, rcx
    add rax, rdx
    inc rdi
    jmp .l
.d:
    ret

ins472:
    mov r8, rdi
    mov r9d, esi
    mov r10d, edx
    mov ecx, edi
    and ecx, 131071
.pr:
    lea rax, [rel htu472]
    cmp byte [rax+rcx], 0
    je .put
    inc ecx
    and ecx, 131071
    jmp .pr
.put:
    lea rax, [rel htu472]
    mov byte [rax+rcx], 1
    lea rax, [rel htm472]
    mov [rax+rcx*8], r8
    lea rax, [rel htn472]
    mov [rax+rcx*4], r9d
    lea rax, [rel hti472]
    mov [rax+rcx*4], r10d
    ret

lk472:
    mov r8, rdi
    mov r9d, esi
    mov r10, rdx
    mov ecx, edi
    and ecx, 131071
.pr:
    lea rax, [rel htu472]
    cmp byte [rax+rcx], 0
    je .no
    lea rax, [rel htm472]
    cmp [rax+rcx*8], r8
    jne .nx
    lea rax, [rel htn472]
    cmp [rax+rcx*4], r9d
    jne .nx
    lea rax, [rel hti472]
    mov eax, [rax+rcx*4]
    lea rdx, [rel wb472]
    mov rdx, [rdx]
    mov rdx, [rdx+rax*8]
    xor eax, eax
.cm:
    cmp eax, r9d
    jge .yes
    movzx esi, byte [r10+rax]
    cmp sil, byte [rdx+rax]
    jne .nx
    inc eax
    jmp .cm
.yes:
    mov eax, 1
    ret
.nx:
    inc ecx
    and ecx, 131071
    jmp .pr
.no:
    xor eax, eax
    ret

findAllConcatenatedWordsInADict:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    mov r13d, esi
    mov r14, rdx
    lea rax, [rel wb472]
    mov [rax], r12
    lea rdi, [rel htu472]
    mov rcx, 140003
    xor eax, eax
    rep stosb
    xor ebx, ebx
.ins:
    cmp ebx, r13d
    jge .insd
    mov rdi, [r12+rbx*8]
    mov [rsp+16], rbx
    call h472
    mov rdi, [r12+rbx*8]
    call strlen
    mov esi, eax
    mov rdi, [r12+rbx*8]
    mov [rsp+16], rbx
    mov edx, ebx
    call ins472
    inc ebx
    jmp .ins
.insd:
    xor ebx, ebx
    xor ebp, ebp
.outer:
    cmp ebx, r13d
    jge .outerd
    mov rdi, [r12+rbx*8]
    call strlen
    mov [rsp+8], eax
    cmp eax, 2
    jl .onext
    lea rax, [rel pw472]
    mov qword [rax], 1
    mov ecx, 1
.pw:
    cmp ecx, [rsp+8]
    jg .pwd
    lea rax, [rel pw472]
    mov rdx, [rax+rcx*8-8]
    imul rdx, rdx, 131
    mov [rax+rcx*8], rdx
    inc ecx
    jmp .pw
.pwd:
    lea rax, [rel ph472]
    mov qword [rax], 0
    mov rdx, [r12+rbx*8]
    mov ecx, 0
.ph:
    cmp ecx, [rsp+8]
    jge .phd
    lea rax, [rel ph472]
    mov r8, [rax+rcx*8]
    imul r8, r8, 131
    movzx r9d, byte [rdx+rcx]
    add r8, r9
    mov [rax+rcx*8+8], r8
    inc ecx
    jmp .ph
.phd:
    lea rax, [rel dp472]
    mov ecx, 1
.clr:
    cmp ecx, [rsp+8]
    jg .clrd
    mov byte [rax+rcx], 0
    inc ecx
    jmp .clr
.clrd:
    mov byte [rax], 1
    mov r8d, 1
.di:
    cmp r8d, [rsp+8]
    jg .did
    xor r9d, r9d
.dj:
    cmp r9d, r8d
    jge .djend
    lea rax, [rel dp472]
    cmp byte [rax+r9], 0
    je .djnext
    test r9d, r9d
    jnz .chk
    cmp r8d, [rsp+8]
    je .djnext
.chk:
    lea rax, [rel ph472]
    mov r10, [rax+r8*8]
    mov r11, [rax+r9*8]
    mov ecx, r8d
    sub ecx, r9d
    lea rax, [rel pw472]
    imul r11, [rax+rcx*8]
    sub r10, r11
    mov rdi, r10
    mov esi, ecx
    mov rdx, [r12+rbx*8]
    mov [rsp+24], r8
    mov [rsp+32], r9
    add rdx, r9
    call lk472
    mov r8, [rsp+24]
    mov r9, [rsp+32]
    test eax, eax
    jz .djnext
    lea rax, [rel dp472]
    mov byte [rax+r8], 1
    inc r8d
    jmp .di
.djnext:
    inc r9d
    jmp .dj
.djend:
    inc r8d
    jmp .di
.did:
    lea rax, [rel dp472]
    mov ecx, [rsp+8]
    cmp byte [rax+rcx], 0
    je .onext
    lea rax, [rel res472]
    mov rdx, [r12+rbx*8]
    mov [rax+rbp*8], rdx
    inc ebp
.onext:
    inc ebx
    jmp .outer
.outerd:
    mov [r14], ebp
    lea rax, [rel res472]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits