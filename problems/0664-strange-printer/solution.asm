; LeetCode 664. Strange Printer
default rel
section .bss
dp664: resd 10000
section .text
global strangePrinter
extern strlen

; strangePrinter(rdi = s) -> eax
strangePrinter:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov rbx, rdi
    call strlen wrt ..plt
    mov ebp, eax
    test ebp, ebp
    jz .zero
    mov r12d, 1
.len:
    cmp r12d, ebp
    jg .done
    xor r13d, r13d
.i:
    mov r14d, r13d
    add r14d, r12d
    dec r14d
    cmp r14d, ebp
    jge .inext
    cmp r12d, 1
    jne .wide
    mov eax, r13d
    imul eax, 100
    add eax, r14d
    movsxd rax, eax
    lea rdx, [rel dp664]
    mov dword [rdx+rax*4], 1
    jmp .nexti
.wide:
    mov eax, r13d
    imul eax, 100
    add eax, r14d
    movsxd r8, eax
    mov r9d, r13d
    imul r9d, 100
    mov ecx, r14d
    dec ecx
    add r9d, ecx
    movsxd r9, r9d
    lea rdx, [rel dp664]
    mov eax, [rdx+r9*4]
    inc eax
    mov [rdx+r8*4], eax
    mov r15d, r13d
.k:
    cmp r15d, r14d
    jge .nexti
    movsxd rax, r15d
    movzx ecx, byte [rbx+rax]
    movsxd rax, r14d
    movzx edx, byte [rbx+rax]
    cmp ecx, edx
    jne .knext
    mov eax, r13d
    imul eax, 100
    add eax, r15d
    movsxd rax, eax
    lea rdx, [rel dp664]
    mov ecx, [rdx+rax*4]
    mov eax, r15d
    inc eax
    cmp eax, r14d
    jge .nopart
    mov eax, r15d
    inc eax
    imul eax, 100
    mov edx, r14d
    dec edx
    add eax, edx
    movsxd rax, eax
    lea rdx, [rel dp664]
    add ecx, [rdx+rax*4]
.nopart:
    mov eax, r13d
    imul eax, 100
    add eax, r14d
    movsxd rax, eax
    lea rdx, [rel dp664]
    cmp ecx, [rdx+rax*4]
    jge .knext
    mov [rdx+rax*4], ecx
.knext:
    inc r15d
    jmp .k
.nexti:
    inc r13d
    jmp .i
.inext:
    inc r12d
    jmp .len
.done:
    lea rdx, [rel dp664]
    movsxd rcx, ebp
    dec ecx
    mov eax, [rdx+rcx*4]
    jmp .ret
.zero:
    xor eax, eax
.ret:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
