; 0648 单词替换
; char *replaceWords(char **dictionary, int dictionarySize, char *sentence)
default rel
global replaceWords
extern strlen
extern malloc

section .text
replaceWords:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    mov r14, rdx
    mov rdi, r14
    call strlen wrt ..plt
    lea rdi, [rax+2]
    call malloc wrt ..plt
    mov r15, rax
    xor ebp, ebp
    mov rbx, r14
.next:
    mov r8, rbx
.scan:
    movzx eax, byte [r8]
    test al, al
    jz .endw
    cmp al, ' '
    je .endw
    inc r8
    jmp .scan
.endw:
    mov r9, r8
    sub r9, rbx
    xor r10d, r10d
    xor r11d, r11d
.dict:
    cmp r11d, r13d
    jae .app
    mov rdx, [r12 + r11*8]
    xor ecx, ecx
.dl:
    movzx eax, byte [rdx + rcx]
    test al, al
    jz .dlend
    inc rcx
    jmp .dl
.dlend:
    cmp rcx, r9
    ja .dnext
    test r10d, r10d
    jz .cmp
    cmp rcx, r10
    jae .dnext
.cmp:
    xor eax, eax
.cmpl:
    cmp rax, rcx
    jae .ok
    mov sil, [rdx + rax]
    cmp sil, [rbx + rax]
    jne .dnext
    inc rax
    jmp .cmpl
.ok:
    mov r10, rcx
.dnext:
    inc r11
    jmp .dict
.app:
    mov rcx, r9
    test r10, r10
    jz .cpy
    mov rcx, r10
.cpy:
    xor eax, eax
.cpyl:
    cmp rax, rcx
    jae .cpyd
    mov sil, [rbx + rax]
    mov [r15 + rbp], sil
    inc rbp
    inc rax
    jmp .cpyl
.cpyd:
    cmp byte [r8], 0
    je .fin
    mov byte [r15 + rbp], ' '
    inc rbp
    lea rbx, [r8+1]
    jmp .next
.fin:
    mov byte [r15 + rbp], 0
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