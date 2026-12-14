; LeetCode 639. Decode Ways II
default rel
section .bss
dp639: resq 130
section .text
global numDecodings
extern strlen

; f639(edi = 单字符) -> eax = 该位单独成字母的方案数
f639:
    cmp edi, '*'
    je .star
    cmp edi, '1'
    jl .zero
    cmp edi, '9'
    jg .zero
    mov eax, 1
    ret
.star:
    mov eax, 9
    ret
.zero:
    xor eax, eax
    ret

; g639(edi = 前一位, esi = 后一位) -> eax = 两位合成一个字母的方案数
g639:
    xor eax, eax
    cmp edi, '1'
    je .one
    cmp edi, '2'
    je .two
    cmp edi, '*'
    je .star
    ret
.one:
    cmp esi, '*'
    je .nine
    mov eax, 1
    ret
.two:
    cmp esi, '*'
    je .six
    mov eax, 1
    cmp esi, '6'
    jle .ok2
    xor eax, eax
.ok2:
    ret
.six:
    mov eax, 6
    ret
.nine:
    mov eax, 9
    ret
.star:
    cmp esi, '*'
    je .fifteen
    cmp esi, '6'
    jle .both
    mov eax, 1
    ret
.both:
    mov eax, 2
    ret
.fifteen:
    mov eax, 15
    ret

; numDecodings(rdi = s) -> eax
numDecodings:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    sub rsp, 32
    mov rbx, rdi
    call strlen wrt ..plt
    mov r12d, eax
    test r12d, r12d
    jz .zero
    mov r13, 1000000007
    mov qword [rel dp639], 1
    movsx edi, byte [rbx]
    call f639
    movsxd rcx, eax
    mov [rel dp639+8], rcx
    mov r14d, 2
.i:
    cmp r14d, r12d
    jg .done
    mov eax, r14d
    dec eax
    cdqe
    movsx edi, byte [rbx+rax]
    mov [rsp], rdi
    call f639
    movsxd rcx, eax
    movsxd rdx, r14d
    dec rdx
    lea r8, [rel dp639]
    mov rax, [r8+rdx*8]
    imul rax, rcx
    mov [rsp+8], rax
    mov eax, r14d
    sub eax, 2
    cdqe
    movsx edi, byte [rbx+rax]
    mov esi, [rsp]
    call g639
    movsxd rcx, eax
    movsxd rdx, r14d
    sub rdx, 2
    lea r8, [rel dp639]
    mov rax, [r8+rdx*8]
    imul rax, rcx
    add rax, [rsp+8]
    xor edx, edx
    div r13
    lea r8, [rel dp639]
    movsxd rcx, r14d
    mov [r8+rcx*8], rdx
    inc r14d
    jmp .i
.done:
    lea r8, [rel dp639]
    movsxd rcx, r12d
    mov rax, [r8+rcx*8]
    jmp .ret
.zero:
    xor eax, eax
.ret:
    add rsp, 32
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
