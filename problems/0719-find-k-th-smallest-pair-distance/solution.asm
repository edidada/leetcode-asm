; LeetCode 719. Find K-th Smallest Pair Distance
default rel
section .text
global smallestDistancePair
extern qsort

cmp719:
    mov eax, [rdi]
    mov edx, [rsi]
    cmp eax, edx
    jl .lt
    jg .gt
    xor eax, eax
    ret
.lt:
    mov eax, -1
    ret
.gt:
    mov eax, 1
    ret

; cnt719(rdi = nums, esi = n, edx = mid) -> eax = 距离 <= mid 的对数
cnt719:
    xor r11d, r11d
    xor r8d, r8d
    xor r9d, r9d
.j:
    cmp r9d, esi
    jge .d
    movsxd r10, r9d
    mov ecx, [rdi+r10*4]
    movsxd rax, r8d
    sub ecx, [rdi+rax*4]
.w:
    cmp ecx, edx
    jle .w2
    inc r8d
    movsxd r10, r9d
    mov ecx, [rdi+r10*4]
    movsxd rax, r8d
    sub ecx, [rdi+rax*4]
    jmp .w
.w2:
    mov eax, r9d
    sub eax, r8d
    add r11d, eax
    inc r9d
    jmp .j
.d:
    mov eax, r11d
    ret

; smallestDistancePair(rdi = nums, esi = n, edx = k) -> eax
smallestDistancePair:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    sub rsp, 24
    mov r12, rdi
    mov r13d, esi
    mov r14d, edx
    mov rdi, r12
    movsxd rsi, r13d
    mov edx, 4
    lea rcx, [rel cmp719]
    call qsort wrt ..plt
    xor ebx, ebx
    mov eax, r13d
    dec eax
    cdqe
    mov ebp, [r12+rax*4]
    mov eax, [r12]
    sub ebp, eax
.b:
    cmp ebx, ebp
    jge .d
    mov eax, ebx
    add eax, ebp
    shr eax, 1
    mov [rsp], eax
    mov rdi, r12
    mov esi, r13d
    mov edx, eax
    call cnt719
    cmp eax, r14d
    jge .hi
    mov eax, [rsp]
    inc eax
    mov ebx, eax
    jmp .b
.hi:
    mov ebp, [rsp]
    jmp .b
.d:
    mov eax, ebx
    add rsp, 24
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
