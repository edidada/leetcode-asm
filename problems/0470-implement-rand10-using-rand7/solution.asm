; LeetCode 470. Implement Rand10() Using Rand7()
default rel
section .text
global rand10
extern rand7

; 两次 rand7 组成 1..49，丢弃 41..49，余下取模 10
rand10:
    push rbx
.l:
    call rand7 wrt ..plt
    mov ecx, eax
    dec ecx
    imul ecx, 7
    mov ebx, ecx
    call rand7 wrt ..plt
    movsxd rdx, ebx
    movsxd rax, eax
    add rax, rdx
    cmp rax, 40
    jg .l
    xor edx, edx
    mov rcx, 10
    div rcx
    mov eax, edx
    inc eax
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
