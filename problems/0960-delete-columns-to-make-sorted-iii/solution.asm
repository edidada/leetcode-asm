; LeetCode 960. Delete Columns to Make Sorted III
default rel
section .bss
dp960: resd 1005
section .text
global minDeletionSize
extern strlen

; minDeletionSize(rdi = strs, esi = n) -> eax
minDeletionSize:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    mov r13d, esi
    mov rdi, [r12]
    call strlen wrt ..plt
    mov ebp, eax              ; 列数
    xor ebx, ebx
    mov r15d, 1
.i:
    cmp ebx, ebp
    jge .done
    lea rdx, [rel dp960]
    movsxd rcx, ebx
    mov dword [rdx+rcx*4], 1
    xor r14d, r14d
.j:
    cmp r14d, ebx
    jge .imax
    xor ecx, ecx
.k:
    cmp ecx, r13d
    jge .ok
    mov rax, [r12+rcx*8]
    movsxd rdx, r14d
    movzx r8d, byte [rax+rdx]
    movsxd r9, ebx
    movzx r10d, byte [rax+r9]
    cmp r8d, r10d
    jg .jnext
    inc ecx
    jmp .k
.ok:
    lea rdx, [rel dp960]
    movsxd rcx, r14d
    mov eax, [rdx+rcx*4]
    inc eax
    movsxd rcx, ebx
    cmp eax, [rdx+rcx*4]
    jle .jnext
    mov [rdx+rcx*4], eax
.jnext:
    inc r14d
    jmp .j
.imax:
    lea rdx, [rel dp960]
    movsxd rcx, ebx
    mov eax, [rdx+rcx*4]
    cmp eax, r15d
    jle .inext
    mov r15d, eax
.inext:
    inc ebx
    jmp .i
.done:
    mov eax, ebp
    sub eax, r15d
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
