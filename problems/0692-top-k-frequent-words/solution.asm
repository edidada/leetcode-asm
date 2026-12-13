; LeetCode 692. Top K Frequent Words
default rel
section .bss
dw692: resq 505
df692: resd 505
dn692: resd 1
section .text
global topKFrequent
extern strcmp
extern malloc

; topKFrequent(rdi = words, esi = wordsSize, edx = k, rcx = returnSize) -> char**
topKFrequent:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    mov r14d, edx
    mov [rcx], edx
    mov dword [rel dn692], 0
    xor ebx, ebx
.build:
    cmp ebx, r13d
    jge .buildd
    mov rax, [r12+rbx*8]
    mov [rsp], rax
    xor r15d, r15d
.srch:
    cmp r15d, [rel dn692]
    jge .add
    mov rdi, [rsp]
    lea rax, [rel dw692]
    mov rsi, [rax+r15*8]
    call strcmp wrt ..plt
    test eax, eax
    jz .hit
    inc r15d
    jmp .srch
.hit:
    lea rax, [rel df692]
    inc dword [rax+r15*4]
    jmp .nextw
.add:
    mov eax, [rel dn692]
    lea rdx, [rel dw692]
    mov rcx, [rsp]
    mov [rdx+rax*8], rcx
    lea rdx, [rel df692]
    mov dword [rdx+rax*4], 1
    inc eax
    mov [rel dn692], eax
.nextw:
    inc ebx
    jmp .build
.buildd:
    xor ebx, ebx
.si:
    mov eax, [rel dn692]
    dec eax
    cmp ebx, eax
    jge .sid
    mov ebp, ebx
    inc ebp
.sj:
    cmp ebp, [rel dn692]
    jge .sjd
    lea rax, [rel df692]
    mov ecx, [rax+rbp*4]
    mov edx, [rax+rbx*4]
    cmp ecx, edx
    jg .swap
    jl .sjc
    lea rax, [rel dw692]
    mov rdi, [rax+rbp*8]
    mov rsi, [rax+rbx*8]
    call strcmp wrt ..plt
    test eax, eax
    jge .sjc
.swap:
    lea rax, [rel dw692]
    mov rdi, [rax+rbp*8]
    mov rsi, [rax+rbx*8]
    mov [rax+rbp*8], rsi
    mov [rax+rbx*8], rdi
    lea rax, [rel df692]
    mov ecx, [rax+rbp*4]
    mov edx, [rax+rbx*4]
    mov [rax+rbp*4], edx
    mov [rax+rbx*4], ecx
.sjc:
    inc ebp
    jmp .sj
.sjd:
    inc ebx
    jmp .si
.sid:
    mov edi, r14d
    shl rdi, 3
    call malloc wrt ..plt
    mov r15, rax
    xor ebx, ebx
.cp:
    cmp ebx, r14d
    jge .cpd
    lea rax, [rel dw692]
    mov rdx, [rax+rbx*8]
    mov [r15+rbx*8], rdx
    inc ebx
    jmp .cp
.cpd:
    mov rax, r15
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits