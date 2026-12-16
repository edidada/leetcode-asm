; 382. Linked List Random Node
; 结构体：{ int *vals; int n; unsigned state; } —— vals 0、n 8、state 12
section .text
global listRandomCreate
global listRandomGetRandom

extern malloc

; Solution *solutionCreate(struct ListNode *head)
listRandomCreate:
    push rbx
    push r12
    push r13
    mov r12, rdi                 ; head
    mov edi, 16
    call malloc wrt ..plt
    mov rbx, rax
    mov dword [rbx + 12], 0x6C078965
    ; 先数长度
    xor r13d, r13d
    mov rax, r12
.count:
    test rax, rax
    jz .counted
    inc r13d
    mov rax, [rax + 8]           ; next 偏移 8
    jmp .count
.counted:
    mov [rbx + 8], r13d
    mov edi, r13d
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx], rax
    ; 填值
    mov rcx, r12
    xor edx, edx
.fill:
    test rcx, rcx
    jz .done
    mov esi, [rcx]
    mov [rax + rdx * 4], esi
    inc edx
    mov rcx, [rcx + 8]
    jmp .fill
.done:
    mov rax, rbx
    pop r13
    pop r12
    pop rbx
    ret

; int solutionGetRandom(Solution *obj)
listRandomGetRandom:
    mov r9, [rdi]                ; vals
    mov ecx, [rdi + 8]           ; n
    mov r8d, [rdi + 12]          ; state
    mov eax, r8d
    mov edx, eax
    shl edx, 13
    xor eax, edx
    mov edx, eax
    shr edx, 17
    xor eax, edx
    mov edx, eax
    shl edx, 5
    xor eax, edx
    mov r8d, eax
    mov [rdi + 12], r8d
    xor edx, edx
    div ecx
    mov eax, [r9 + rdx * 4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits