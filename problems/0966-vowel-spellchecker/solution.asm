; LeetCode 966. Vowel Spellchecker
default rel
section .bss
emp966: resb 1
section .text
global spellchecker
extern malloc

; 小写化：al -> al
low966:
    cmp al, 'A'
    jb .r
    cmp al, 'Z'
    ja .r
    add al, 32
.r:
    ret

; 元音归一：al -> al（先小写，aeiou -> '*'）
vw966:
    call low966
    cmp al, 'a'
    je .st
    cmp al, 'e'
    je .st
    cmp al, 'i'
    je .st
    cmp al, 'o'
    je .st
    cmp al, 'u'
    jne .r
.st:
    mov al, '*'
.r:
    ret

; int eqci966(const char *a, const char *b)
eqci966:
.l:
    movzx eax, byte [rdi]
    movzx ecx, byte [rsi]
    call low966
    mov dl, al
    mov al, cl
    call low966
    cmp dl, al
    jne .no
    test dl, dl
    jz .yes
    inc rdi
    inc rsi
    jmp .l
.yes:
    mov eax, 1
    ret
.no:
    xor eax, eax
    ret

; int eqvw966(const char *a, const char *b)
eqvw966:
.l:
    movzx eax, byte [rdi]
    movzx ecx, byte [rsi]
    call vw966
    mov dl, al
    mov al, cl
    call vw966
    cmp dl, al
    jne .no
    test dl, dl
    jz .yes
    inc rdi
    inc rsi
    jmp .l
.yes:
    mov eax, 1
    ret
.no:
    xor eax, eax
    ret

; char **spellchecker(char **wordlist, int wordlistSize, char **queries,
;                     int queriesSize, int *returnSize)
spellchecker:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov [rsp], rdi             ; wordlist
    mov [rsp+8], esi           ; wl
    mov [rsp+16], rdx          ; queries
    mov [rsp+24], ecx          ; qn
    mov [rsp+32], r8           ; returnSize
    movsxd rdi, ecx
    shl rdi, 3
    call malloc wrt ..plt
    mov r12, rax               ; out
    mov eax, [rsp+24]
    mov rdx, [rsp+32]
    mov [rdx], eax
    xor r13d, r13d             ; i
.qloop:
    cmp r13d, [rsp+24]
    jge .done
    mov r14, [rsp+16]
    mov r14, [r14 + r13*8]     ; query
    ; 1) 精确
    xor ebx, ebx
.e1:
    cmp ebx, [rsp+8]
    jge .e2start
    mov r15, [rsp]
    mov r15, [r15 + rbx*8]
    mov rdi, r14
    mov rsi, r15
.s1:
    movzx eax, byte [rdi]
    cmp al, [rsi]
    jne .e1n
    test al, al
    jz .hit
    inc rdi
    inc rsi
    jmp .s1
.e1n:
    inc ebx
    jmp .e1
.e2start:
    xor ebx, ebx
.e2:
    cmp ebx, [rsp+8]
    jge .e3start
    mov r15, [rsp]
    mov r15, [r15 + rbx*8]
    mov rdi, r14
    mov rsi, r15
    call eqci966
    test eax, eax
    jnz .hit
    inc ebx
    jmp .e2
.e3start:
    xor ebx, ebx
.e3:
    cmp ebx, [rsp+8]
    jge .miss
    mov r15, [rsp]
    mov r15, [r15 + rbx*8]
    mov rdi, r14
    mov rsi, r15
    call eqvw966
    test eax, eax
    jnz .hit
    inc ebx
    jmp .e3
.miss:
    lea r15, [rel emp966]
    mov byte [r15], 0
.hit:
    mov [r12 + r13*8], r15
    inc r13d
    jmp .qloop
.done:
    mov rax, r12
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
