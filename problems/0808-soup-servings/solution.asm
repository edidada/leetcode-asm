; LeetCode 808. Soup Servings
default rel
section .bss
memo808: resq 40401
section .rodata
align 8
negone808: dq 0xBFF0000000000000
quarter808: dd 4,0, 3,1, 2,2, 1,3
section .text
global soupServings

; double soupServings(int n)
; 以 25ml 为一个单位做记忆化搜索；n 足够大时概率与 1 的差小于 1e-5，直接返回 1。
soupServings:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov eax, edi
    cmp eax, 4800
    jge .one
    add eax, 24
    xor edx, edx
    mov ecx, 25
    div ecx
    mov ebp, eax
    lea r15, [rel memo808]
    mov rax, 0xBFF0000000000000
    xor ecx, ecx
.fill:
    cmp ecx, 40401
    jge .go
    mov [r15 + rcx*8], rax
    inc ecx
    jmp .fill
.go:
    mov edi, ebp
    mov esi, ebp
    call soup808
    jmp .out
.one:
    mov rax, 0x3FF0000000000000
    movq xmm0, rax
.out:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; double soup808(int a, int b)
soup808:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12d, edi
    mov r13d, esi
    test r12d, r12d
    jg .check_b
    test r13d, r13d
    jg .ret_one
    mov rax, 0x3FE0000000000000
    jmp .ret_x
.ret_one:
    mov rax, 0x3FF0000000000000
.ret_x:
    movq xmm0, rax
    jmp .out
.check_b:
    test r13d, r13d
    jg .memo
    xorpd xmm0, xmm0
    jmp .out
.memo:
    lea r15, [rel memo808]
    mov eax, r12d
    imul eax, 201
    add eax, r13d
    mov r14d, eax
    movsd xmm0, [r15 + rax*8]
    ucomisd xmm0, [rel negone808]
    jne .out
    mov qword [rsp], 0
    lea rbx, [rel quarter808]
    mov ebp, 4
.term:
    mov edi, r12d
    sub edi, [rbx]
    jns .t1
    xor edi, edi
.t1:
    mov esi, r13d
    sub esi, [rbx + 4]
    jns .t2
    xor esi, esi
.t2:
    call soup808
    addsd xmm0, [rsp]
    movsd [rsp], xmm0
    add rbx, 8
    dec ebp
    jnz .term
    mov rax, 0x3FD0000000000000
    movq xmm1, rax
    movsd xmm0, [rsp]
    mulsd xmm0, xmm1
    movsd [r15 + r14*8], xmm0
.out:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
