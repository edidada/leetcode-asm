; LeetCode 880. Decoded String at Index
default rel
section .bss
resbuf880: resb 2
section .text
global decodeAtIndex
extern malloc

; char *decodeAtIndex(char *s, int k)
; 先正向算出解码总长（超过 2e9 即截断），再反向收缩定位第 k 个字符。
decodeAtIndex:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi              ; k
    xor r14d, r14d             ; 长度
    xor ebx, ebx
.len_loop:
    movzx eax, byte [r12 + rbx]
    test al, al
    jz .back_init
    cmp al, '0'
    jb .len_char
    cmp al, '9'
    ja .len_char
    sub eax, '0'
    imul r14d, eax
    cmp r14d, 2000000000
    jle .len_next
    mov r14d, 2000000000
    jmp .len_next
.len_char:
    inc r14d
.len_next:
    inc ebx
    jmp .len_loop
.back_init:
    dec ebx
.back:
    test ebx, ebx
    js .none
    movzx eax, byte [r12 + rbx]
    cmp al, '0'
    jb .b_char
    cmp al, '9'
    ja .b_char
    sub eax, '0'
    ; len /= digit; k = (k-1) % len + 1
    mov ecx, eax
    mov eax, r14d
    xor edx, edx
    div ecx
    mov r14d, eax
    mov eax, r13d
    dec eax
    xor edx, edx
    div r14d
    lea r13d, [rdx + 1]
    dec ebx
    jmp .back
.b_char:
    cmp r14d, r13d
    jne .b_dec
    mov edi, 2
    call malloc wrt ..plt
    movzx edx, byte [r12 + rbx]
    mov [rax], dl
    mov byte [rax + 1], 0
    jmp .out
.b_dec:
    dec r14d
    dec ebx
    jmp .back
.none:
    xor eax, eax
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits