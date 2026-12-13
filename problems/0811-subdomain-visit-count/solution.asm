; LeetCode 811. Subdomain Visit Count
default rel
section .bss
name811: resb 400*96
cnt811:  resd 400
n811:    resd 1
section .rodata
fmt811:  db "%d %s", 0
section .text
global subdomainVisits
extern malloc
extern sprintf

; char **subdomainVisits(char **cpdomains, int cpdomainsSize, int *returnSize)
subdomainVisits:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi               ; cpdomains
    mov r13d, esi              ; size
    mov r14, rdx               ; returnSize
    mov dword [rel n811], 0
    xor r15d, r15d
.loop:
    cmp r15d, r13d
    jge .done
    mov rbx, [r12 + r15*8]
    xor esi, esi
.pc:
    movzx eax, byte [rbx]
    cmp al, '0'
    jb .pcd
    cmp al, '9'
    ja .pcd
    imul esi, esi, 10
    sub eax, '0'
    add esi, eax
    inc rbx
    jmp .pc
.pcd:
    inc rbx                    ; 跳过空格，rbx = 域名起点
    mov ebp, esi               ; 计数
.sfx:
    mov rdi, rbx
    mov esi, ebp
    call reg811
.scan:
    movzx eax, byte [rbx]
    test al, al
    jz .nexti
    cmp al, '.'
    je .dot
    inc rbx
    jmp .scan
.dot:
    inc rbx
    jmp .sfx
.nexti:
    inc r15d
    jmp .loop
.done:
    mov edi, [rel n811]
    shl rdi, 3
    call malloc wrt ..plt
    mov [rsp+8], rax           ; out
    xor r15d, r15d
.ol:
    cmp r15d, [rel n811]
    jge .odone
    mov edi, 32
    call malloc wrt ..plt
    mov rcx, [rsp+8]
    mov [rcx + r15*8], rax
    mov rdi, rax
    lea rsi, [rel fmt811]
    lea rbp, [rel cnt811]
    mov edx, [rbp + r15*4]
    imul rcx, r15, 96
    lea r8, [rel name811]
    add rcx, r8
    xor eax, eax
    call sprintf wrt ..plt
    inc r15d
    jmp .ol
.odone:
    mov eax, [rel n811]
    mov [r14], eax
    mov rax, [rsp+8]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; reg811(name, count)：线性表里累加或登记
reg811:
    push rbx
    push rbp
    push r12
    push r13
    sub rsp, 8
    mov rbx, rdi
    mov r12d, esi
    xor r13d, r13d
.sl:
    cmp r13d, [rel n811]
    jge .add
    imul rax, r13, 96
    lea rdx, [rel name811]
    add rdx, rax
    xor ecx, ecx
.cmp:
    mov al, [rbx+rcx]
    cmp al, [rdx+rcx]
    jne .nosame
    test al, al
    jz .hit
    inc ecx
    jmp .cmp
.hit:
    lea rdx, [rel cnt811]
    add dword [rdx + r13*4], r12d
    jmp .done
.nosame:
    inc r13d
    jmp .sl
.add:
    mov eax, [rel n811]
    imul rax, rax, 96
    lea rdx, [rel name811]
    add rdx, rax
    xor ecx, ecx
.cp:
    mov al, [rbx+rcx]
    mov [rdx+rcx], al
    test al, al
    jz .cpd
    inc ecx
    jmp .cp
.cpd:
    mov eax, [rel n811]
    lea rdx, [rel cnt811]
    mov [rdx+rax*4], r12d
    inc dword [rel n811]
.done:
    add rsp, 8
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits