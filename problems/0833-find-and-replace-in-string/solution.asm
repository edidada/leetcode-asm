; LeetCode 833. Find And Replace in String
default rel
section .bss
mark833: resd 1005
idx833:  resd 1005
section .text
global findReplaceString
extern malloc
extern strlen

; char *findReplaceString(char *s, int *indices, int indicesSize,
;                         char **sources, int sourcesSize, char **targets, int targetsSize)
findReplaceString:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov [rsp], rdi             ; s
    mov [rsp+8], rsi           ; indices
    mov [rsp+16], rdx          ; indicesSize
    mov [rsp+24], rcx          ; sources
    mov [rsp+32], r9           ; targets
    call strlen wrt ..plt
    mov [rsp+40], rax          ; slen
    ; 清标记表
    lea rdi, [rel mark833]
    xor eax, eax
    mov ecx, 1005
.clr:
    dec ecx
    mov [rdi + rcx*4], eax
    jnz .clr
    ; 逐条尝试匹配
    xor r10d, r10d
.mark:
    cmp r10d, [rsp+16]
    jge .size
    mov r11, [rsp+8]
    movsxd r12, dword [r11 + r10*4]   ; p
    mov r11, [rsp+24]
    mov rbp, [r11 + r10*8]            ; src
    mov [rsp+48], r10
    mov rdi, rbp
    call strlen wrt ..plt
    mov r10, [rsp+48]
    add rax, r12
    cmp rax, [rsp+40]
    jg .next
    xor ecx, ecx
    mov rax, [rsp]
.cmp:
    mov dl, [rbp + rcx]
    test dl, dl
    jz .hit
    cmp dl, [rax + r12]
    jne .next
    inc rcx
    inc r12
    jmp .cmp
.hit:
    mov r11, [rsp+8]
    movsxd r12, dword [r11 + r10*4]
    lea rdx, [rel mark833]
    mov dword [rdx + r12*4], 1
    lea rdx, [rel idx833]
    mov [rdx + r12*4], r10d
.next:
    inc r10d
    jmp .mark
.size:
    mov r13, [rsp+40]
    add r13, 2
    xor r10d, r10d
.sz:
    cmp r10d, [rsp+16]
    jge .alloc
    mov r11, [rsp+24]
    mov [rsp+48], r10
    mov rdi, [r11 + r10*8]
    call strlen wrt ..plt
    mov r10, [rsp+48]
    add r13, rax
    inc r10d
    jmp .sz
.alloc:
    mov rdi, r13
    call malloc wrt ..plt
    mov r14, rax               ; out
    xor ebx, ebx               ; 读位置
    xor r15d, r15d             ; 写位置
.copy:
    mov rax, [rsp]
    movzx ecx, byte [rax + rbx]
    test cl, cl
    jz .done
    lea rdx, [rel mark833]
    cmp dword [rdx + rbx*4], 0
    je .plain
    lea rdx, [rel idx833]
    movsxd r12, dword [rdx + rbx*4]   ; 替换序号
    mov r11, [rsp+32]
    mov rbp, [r11 + r12*8]            ; target
    xor ecx, ecx
.tcopy:
    mov dl, [rbp + rcx]
    test dl, dl
    jz .tdone
    mov [r14 + r15], dl
    inc r15
    inc rcx
    jmp .tcopy
.tdone:
    mov r11, [rsp+24]
    mov rbp, [r11 + r12*8]            ; source
    xor ecx, ecx
.scnt:
    cmp byte [rbp + rcx], 0
    je .sdone
    inc ecx
    jmp .scnt
.sdone:
    add ebx, ecx
    jmp .copy
.plain:
    mov byte [r14 + r15], cl
    inc r15
    inc ebx
    jmp .copy
.done:
    mov byte [r14 + r15], 0
    mov rax, r14
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
