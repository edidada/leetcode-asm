; LeetCode 833. Find And Replace in String
default rel
section .bss
repl833: resd 1005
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
    sub rsp, 40
    mov [rsp], rdi             ; s
    mov [rsp+8], rsi           ; indices
    mov [rsp+16], rdx          ; indicesSize
    mov [rsp+24], rcx          ; sources
    mov [rsp+32], r8           ; targets
    mov ebp, r9d               ; targetsSize
    ; 清空替换表
    lea rdi, [rel repl833]
    xor eax, eax
    mov ecx, 1005
.clr:
    mov dword [rdi + rcx*4 - 4], eax
    loop .clr
    ; 标记可替换位置
    xor r10d, r10d
.mark:
    cmp r10d, [rsp+16]
    jge .build
    mov r11, [rsp+8]
    mov eax, [r11 + r10*4]     ; 起点
    mov r11, [rsp+24]
    mov r11, [r11 + r10*8]     ; source
    mov r12, [rsp]
    xor ecx, ecx
.cmp_loop:
    movzx edx, byte [r11 + rcx]
    test dl, dl
    jz .matched
    movzx esi, byte [r12 + rax]
    cmp dl, sil
    jne .mark_next
    inc eax
    inc ecx
    jmp .cmp_loop
.matched:
    mov r11, [rsp+8]
    mov eax, [r11 + r10*4]
    lea rcx, [rel repl833]
    lea edx, [r10 + 1]
    mov [rcx + rax*4], edx
.mark_next:
    inc r10d
    jmp .mark
.build:
    mov rdi, [rsp]
    call strlen wrt ..plt
    mov r13, rax
    add r13, 2
    xor r10d, r10d
.size_loop:
    cmp r10d, ebp
    jge .alloc
    mov r11, [rsp+32]
    mov rdi, [r11 + r10*8]
    call strlen wrt ..plt
    add r13, rax
    inc r10d
    jmp .size_loop
.alloc:
    mov rdi, r13
    call malloc wrt ..plt
    mov r12, rax               ; 输出指针
    xor ebx, ebx               ; 读位置
    xor r15d, r15d             ; 写位置
.copy_loop:
    mov r14, [rsp]
    movzx eax, byte [r14 + rbx]
    test al, al
    jz .finish
    lea rcx, [rel repl833]
    mov edx, [rcx + rbx*4]
    test edx, edx
    jz .plain
    dec edx                    ; 第几个替换
    mov r11, [rsp+32]
    mov r11, [r11 + rdx*8]     ; target
    xor ecx, ecx
.tcopy:
    movzx eax, byte [r11 + rcx]
    test al, al
    jz .tdone
    mov [r12 + r15], al
    inc r15
    inc ecx
    jmp .tcopy
.tdone:
    mov r11, [rsp+8]
    mov eax, [r11 + rdx*4]
    mov r11, [rsp+24]
    mov r11, [r11 + rdx*8]     ; source
    xor ecx, ecx
.scount:
    cmp byte [r11 + rcx], 0
    je .sdone
    inc ecx
    jmp .scount
.sdone:
    add ebx, ecx
    jmp .copy_loop
.plain:
    mov [r12 + r15], al
    inc r15
    inc ebx
    jmp .copy_loop
.finish:
    mov byte [r12 + r15], 0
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