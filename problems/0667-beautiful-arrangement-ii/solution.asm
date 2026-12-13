; LeetCode 667. Beautiful Arrangement II
default rel
section .text
extern malloc
global constructArray

; int *constructArray(int n, int k, int *returnSize)
; 前 k+1 项在 1..k+1 间高低交替造出 k 种差值，其余 k+2..n 顺序追加保持差值 1。
constructArray:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12d, edi
    mov r13d, esi
    mov r14, rdx
    mov edi, r12d
    shl edi, 2
    call malloc wrt ..plt
    mov r15, rax
    xor ebx, ebx
.gen1:
    cmp ebx, r13d
    jg .gen2
    mov eax, ebx
    shr eax, 1
    test ebx, 1
    jnz .odd
    inc eax
    jmp .st
.odd:
    mov edx, r13d
    inc edx
    sub edx, eax
    mov eax, edx
.st:
    mov [r15 + rbx*4], eax
    inc ebx
    jmp .gen1
.gen2:
    mov eax, r13d
    add eax, 2
.rest:
    cmp ebx, r12d
    jge .done
    mov [r15 + rbx*4], eax
    inc eax
    inc ebx
    jmp .rest
.done:
    mov [r14], r12d
    mov rax, r15
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits