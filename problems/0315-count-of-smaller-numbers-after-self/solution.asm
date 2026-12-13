global countSmaller
extern qsort

section .bss
res315: resd 100005
sorted315: resd 100005
bit315: resd 100005

section .text
cmp315:
    mov eax, [rdi]
    mov edx, [rsi]
    cmp eax, edx
    jl .l
    jg .g
    xor eax, eax
    ret
.l:
    mov eax, -1
    ret
.g:
    mov eax, 1
    ret

lb315:
    xor ecx, ecx
    mov r8d, esi
.l:
    cmp ecx, r8d
    jge .d
    mov eax, ecx
    add eax, r8d
    shr eax, 1
    mov r9d, [rdi+rax*4]
    cmp r9d, edx
    jl .less
    mov r8d, eax
    jmp .l
.less:
    lea ecx, [rax+1]
    jmp .l
.d:
    mov eax, ecx
    ret

ub315:
    xor ecx, ecx
    mov r8d, esi
.l:
    cmp ecx, r8d
    jge .d
    mov eax, ecx
    add eax, r8d
    shr eax, 1
    mov r9d, [rdi+rax*4]
    cmp r9d, edx
    jle .less
    mov r8d, eax
    jmp .l
.less:
    lea ecx, [rax+1]
    jmp .l
.d:
    mov eax, ecx
    ret

badd315:
    mov eax, edi
    lea rdx, [rel bit315]
.l:
    cmp eax, 100004
    jg .d
    add [rdx+rax*4], esi
    mov ecx, eax
    neg ecx
    and ecx, eax
    add eax, ecx
    jmp .l
.d:
    ret

bq315:
    xor r8d, r8d
    mov eax, edi
    lea rdx, [rel bit315]
.l:
    test eax, eax
    jle .d
    add r8d, [rdx+rax*4]
    mov ecx, eax
    neg ecx
    and ecx, eax
    sub eax, ecx
    jmp .l
.d:
    mov eax, r8d
    ret

countSmaller:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov rbx, rdi
    mov ebp, esi
    mov r12, rdx
    mov [r12], ebp
    lea rdi, [rel sorted315]
    xor ecx, ecx
.cp:
    cmp ecx, ebp
    jge .cpd
    mov eax, [rbx+rcx*4]
    mov [rdi+rcx*4], eax
    inc ecx
    jmp .cp
.cpd:
    lea rdi, [rel sorted315]
    mov esi, ebp
    mov edx, 4
    lea rcx, [rel cmp315]
    call qsort wrt ..plt
    lea rdi, [rel bit315]
    xor eax, eax
    mov ecx, 100005
    rep stosd
    mov r13d, ebp
    dec r13d
.lp:
    test r13d, r13d
    js .lpd
    mov r14d, [rbx+r13*4]
    lea rdi, [rel sorted315]
    mov esi, ebp
    mov edx, r14d
    call lb315
    mov r15d, eax
    lea rdi, [rel sorted315]
    mov esi, ebp
    mov edx, r14d
    call ub315
    mov edi, eax
    call bq315
    mov [rsp], eax
    mov edi, r15d
    call bq315
    mov ecx, [rsp]
    sub ecx, eax
    lea rdx, [rel res315]
    mov [rdx+r13*4], ecx
    lea edi, [r15+1]
    mov esi, 1
    call badd315
    dec r13d
    jmp .lp
.lpd:
    lea rax, [rel res315]
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits