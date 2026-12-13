; LeetCode 690. Employee Importance
default rel
section .bss
em690: resq 1
esz690: resd 1
section .text
global getImportance

; dfs690(edi = 员工下标) -> eax = 重要度之和
dfs690:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r14d, edi
    mov rax, [rel em690]
    mov rax, [rax+r14*8]
    mov rbp, rax
    mov r12d, [rbp+4]
    xor r15d, r15d
.loop:
    cmp r15d, [rbp+16]
    jge .done
    mov rdx, [rbp+8]
    mov edi, [rdx+r15*4]
    mov rax, [rel em690]
    mov ecx, [rel esz690]
    xor ebx, ebx
.find:
    cmp ebx, ecx
    jge .next
    mov rsi, [rax+rbx*8]
    cmp dword [rsi], edi
    je .found
    inc ebx
    jmp .find
.found:
    mov edi, ebx
    call dfs690
    add r12d, eax
.next:
    inc r15d
    jmp .loop
.done:
    mov eax, r12d
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; getImportance(rdi = employees, esi = employeesSize, edx = id)
getImportance:
    push rbx
    push r12
    sub rsp, 8
    mov [rel em690], rdi
    mov [rel esz690], esi
    xor ebx, ebx
.f:
    cmp ebx, esi
    jge .nf
    mov rax, [rdi+rbx*8]
    cmp dword [rax], edx
    je .h
    inc ebx
    jmp .f
.h:
    mov edi, ebx
    call dfs690
    jmp .out
.nf:
    xor eax, eax
.out:
    add rsp, 8
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits