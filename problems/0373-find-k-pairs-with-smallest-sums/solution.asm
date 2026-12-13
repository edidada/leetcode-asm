extern malloc

global kSmallestPairs

section .bss
hs373: resd 1010
hi373: resd 1010
hj373: resd 1010
sz373: resd 1
pairs373: resd 2020
cols373: resd 1010
retp373: resq 1010

section .text
; rdi=p rsi=q -> eax 1 if triple[p] > triple[q] else 0
cmp373:
    lea rax, [rel hs373]
    mov ecx, [rax+rdi*4]
    mov edx, [rax+rsi*4]
    cmp ecx, edx
    jg .gt
    jl .lt
    lea rax, [rel hi373]
    mov ecx, [rax+rdi*4]
    mov edx, [rax+rsi*4]
    cmp ecx, edx
    jg .gt
    jl .lt
    lea rax, [rel hj373]
    mov ecx, [rax+rdi*4]
    mov edx, [rax+rsi*4]
    cmp ecx, edx
    jg .gt
.lt:
    xor eax, eax
    ret
.gt:
    mov eax, 1
    ret

swap373:
    lea rax, [rel hs373]
    mov ecx, [rax+rdi*4]
    mov edx, [rax+rsi*4]
    mov [rax+rdi*4], edx
    mov [rax+rsi*4], ecx
    lea rax, [rel hi373]
    mov ecx, [rax+rdi*4]
    mov edx, [rax+rsi*4]
    mov [rax+rdi*4], edx
    mov [rax+rsi*4], ecx
    lea rax, [rel hj373]
    mov ecx, [rax+rdi*4]
    mov edx, [rax+rsi*4]
    mov [rax+rdi*4], edx
    mov [rax+rsi*4], ecx
    ret

up373:
    push rbx
    push rbp
    push r12
    mov r12d, edi
.l:
    test r12d, r12d
    jz .d
    mov ebx, r12d
    dec ebx
    sar ebx, 1
    mov rdi, r12
    mov rsi, rbx
    call cmp373
    test eax, eax
    jz .d
    mov rdi, r12
    mov rsi, rbx
    call swap373
    mov r12d, ebx
    jmp .l
.d:
    pop r12
    pop rbp
    pop rbx
    ret

dn373:
    push rbx
    push rbp
    push r12
    mov r12d, edi
.l:
    mov ebx, r12d
    add ebx, ebx
    inc ebx
    mov eax, [rel sz373]
    cmp ebx, eax
    jge .d
    mov ebp, ebx
    inc ebp
    cmp ebp, eax
    jge .noc
    mov rdi, rbp
    mov rsi, rbx
    call cmp373
    test eax, eax
    jz .noc
    mov ebx, ebp
.noc:
    mov rdi, rbx
    mov rsi, r12
    call cmp373
    test eax, eax
    jz .d
    mov rdi, rbx
    mov rsi, r12
    call swap373
    mov r12d, ebx
    jmp .l
.d:
    pop r12
    pop rbp
    pop rbx
    ret

kSmallestPairs:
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
    mov ebx, ecx
    mov r15d, r8d
    mov [rsp+8], r9
    mov rax, [rsp+96]
    mov [rsp+16], rax
    mov dword [rel sz373], 0
    mov eax, r13d
    cmp eax, r15d
    jle .l1
    mov eax, r15d
.l1:
    mov [rsp+24], eax
    mov eax, ebx
    cmp eax, r15d
    jle .l2
    mov eax, r15d
.l2:
    mov [rsp+32], eax
    xor ecx, ecx
.fi:
    cmp ecx, [rsp+24]
    jge .fid
    xor edx, edx
.fj:
    cmp edx, [rsp+32]
    jge .fjd
    mov eax, [r12+rcx*4]
    mov r8d, [r14+rdx*4]
    add eax, r8d
    mov r9d, [rel sz373]
    cmp r9d, r15d
    jge .full
    lea r10, [rel hs373]
    mov [r10+r9*4], eax
    lea r10, [rel hi373]
    mov [r10+r9*4], ecx
    lea r10, [rel hj373]
    mov [r10+r9*4], edx
    inc r9d
    mov [rel sz373], r9d
    push rcx
    push rdx
    mov edi, r9d
    dec edi
    call up373
    pop rdx
    pop rcx
    jmp .next
.full:
    lea r10, [rel hs373]
    mov r11d, [r10]
    cmp eax, r11d
    jl .repl
    jg .next
    lea r10, [rel hi373]
    mov r11d, [r10]
    cmp ecx, r11d
    jl .repl
    jg .next
    lea r10, [rel hj373]
    mov r11d, [r10]
    cmp edx, r11d
    jl .repl
    jmp .next
.repl:
    lea r10, [rel hs373]
    mov [r10], eax
    lea r10, [rel hi373]
    mov [r10], ecx
    lea r10, [rel hj373]
    mov [r10], edx
    push rcx
    push rdx
    xor edi, edi
    call dn373
    pop rdx
    pop rcx
.next:
    inc edx
    jmp .fj
.fjd:
    inc ecx
    jmp .fi
.fid:
    mov eax, [rel sz373]
    mov [rsp+32], eax
    dec eax
.ex:
    test eax, eax
    jle .exd
    push rax
    xor edi, edi
    mov esi, eax
    call swap373
    pop rax
    mov [rel sz373], eax
    push rax
    xor edi, edi
    call dn373
    pop rax
    dec eax
    jmp .ex
.exd:
    mov rcx, [rsp+8]
    mov eax, [rsp+32]
    mov [rcx], eax
    lea r10, [rel cols373]
    lea r11, [rel retp373]
    lea r9, [rel pairs373]
    xor ecx, ecx
.ot:
    cmp ecx, [rsp+32]
    jge .otd
    lea rax, [rel hi373]
    mov eax, [rax+rcx*4]
    mov eax, [r12+rax*4]
    mov [r9+rcx*8], eax
    lea rax, [rel hj373]
    mov eax, [rax+rcx*4]
    mov eax, [r14+rax*4]
    mov [r9+rcx*8+4], eax
    mov eax, ecx
    add eax, eax
    movsxd rax, eax
    lea rdx, [r9+rax*4]
    mov [r11+rcx*8], rdx
    mov dword [r10+rcx*4], 2
    inc ecx
    jmp .ot
.otd:
    mov rax, [rsp+16]
    mov [rax], r10
    lea rax, [rel retp373]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits