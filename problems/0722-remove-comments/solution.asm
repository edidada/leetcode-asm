; LeetCode 722. Remove Comments
default rel
section .bss
buf722: resb 512
out722: resq 205
section .text
global removeComments
extern strdup

; removeComments(rdi = source, esi = n, rdx = returnSize) -> rax
removeComments:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    mov r13d, esi
    mov [rsp+8], rdx
    mov dword [rsp+16], 0
    xor ebx, ebx
    xor ebp, ebp
    xor r15d, r15d
.line:
    cmp ebp, r13d
    jge .done
    mov r10, [r12+rbp*8]
    xor r14d, r14d
.li:
    movsxd rcx, r14d
    movzx eax, byte [r10+rcx]
    test eax, eax
    jz .lend
    test r15d, r15d
    jnz .inblk
    cmp eax, '/'
    jne .app
    mov ecx, r14d
    inc ecx
    movsxd rcx, ecx
    movzx edx, byte [r10+rcx]
    cmp edx, '/'
    je .lend
    cmp edx, '*'
    jne .app
    mov r15d, 1
    add r14d, 2
    jmp .li
.inblk:
    cmp eax, '*'
    jne .ib2
    mov ecx, r14d
    inc ecx
    movsxd rcx, ecx
    movzx edx, byte [r10+rcx]
    cmp edx, '/'
    jne .ib2
    xor r15d, r15d
    add r14d, 2
    jmp .li
.ib2:
    inc r14d
    jmp .li
.app:
    mov ecx, [rsp+16]
    movsxd rcx, ecx
    lea rdx, [rel buf722]
    mov [rdx+rcx], al
    inc dword [rsp+16]
    inc r14d
    jmp .li
.lend:
    test r15d, r15d
    jnz .lnx
    mov ecx, [rsp+16]
    test ecx, ecx
    jz .lnx
    movsxd rcx, ecx
    lea rdx, [rel buf722]
    mov byte [rdx+rcx], 0
    lea rdi, [rel buf722]
    call strdup wrt ..plt
    lea rdx, [rel out722]
    movsxd rcx, ebx
    mov [rdx+rcx*8], rax
    inc ebx
    mov dword [rsp+16], 0
.lnx:
    inc ebp
    jmp .line
.done:
    mov rax, [rsp+8]
    mov [rax], ebx
    lea rax, [rel out722]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
