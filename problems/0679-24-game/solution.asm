; LeetCode 679. 24 Game
default rel
section .rodata
c24_679:   dq 0x4038000000000000
ceps679:   dq 0x3EB0C6F7A0B5ED8D
section .text
global judgePoint24

; dfs679(rdi = double 数组, esi = n) -> eax 0/1
dfs679:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov rbp, rdi
    mov ebx, esi
    cmp ebx, 1
    jne .multi
    movsd xmm0, [rbp]
    subsd xmm0, [rel c24_679]
    movq rax, xmm0
    btr rax, 63
    movq xmm0, rax
    ucomisd xmm0, [rel ceps679]
    jb .t
    xor eax, eax
    jmp .ret
.t:
    mov eax, 1
    jmp .ret
.multi:
    xor r12d, r12d
.i:
    cmp r12d, ebx
    jge .f
    mov r13d, r12d
    inc r13d
.j:
    cmp r13d, ebx
    jge .inext
    xor r14d, r14d
    xor r15d, r15d
.cp:
    cmp r14d, ebx
    jge .cpd
    cmp r14d, r12d
    je .skip
    cmp r14d, r13d
    je .skip
    movsxd rax, r14d
    movsd xmm0, [rbp+rax*8]
    movsxd rcx, r15d
    movsd [rsp+rcx*8], xmm0
    inc r15d
.skip:
    inc r14d
    jmp .cp
.cpd:
    ; a + b
    movsd xmm0, [rbp+r12*8]
    addsd xmm0, [rbp+r13*8]
    lea rdi, [rsp]
    mov esi, ebx
    call store679
    test eax, eax
    jnz .t
    ; a - b
    movsd xmm0, [rbp+r12*8]
    subsd xmm0, [rbp+r13*8]
    lea rdi, [rsp]
    mov esi, ebx
    call store679
    test eax, eax
    jnz .t
    ; b - a
    movsd xmm0, [rbp+r13*8]
    subsd xmm0, [rbp+r12*8]
    lea rdi, [rsp]
    mov esi, ebx
    call store679
    test eax, eax
    jnz .t
    ; a * b
    movsd xmm0, [rbp+r12*8]
    mulsd xmm0, [rbp+r13*8]
    lea rdi, [rsp]
    mov esi, ebx
    call store679
    test eax, eax
    jnz .t
    ; a / b
    movsd xmm3, [rbp+r13*8]
    xorpd xmm1, xmm1
    ucomisd xmm3, xmm1
    je .noab
    movsd xmm0, [rbp+r12*8]
    divsd xmm0, xmm3
    lea rdi, [rsp]
    mov esi, ebx
    call store679
    test eax, eax
    jnz .t
.noab:
    ; b / a
    movsd xmm2, [rbp+r12*8]
    xorpd xmm1, xmm1
    ucomisd xmm2, xmm1
    je .next
    movsd xmm0, [rbp+r13*8]
    divsd xmm0, xmm2
    lea rdi, [rsp]
    mov esi, ebx
    call store679
    test eax, eax
    jnz .t
.next:
    inc r13d
    jmp .j
.inext:
    inc r12d
    jmp .i
.f:
    xor eax, eax
.ret:
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; store679(rdi = 目标数组, esi = n, xmm0 = 结果) -> eax = dfs 结果
store679:
    push rbx
    sub rsp, 8
    mov eax, esi
    sub eax, 2
    movsxd rbx, eax
    movsd [rdi+rbx*8], xmm0
    mov eax, esi
    dec eax
    mov esi, eax
    call dfs679
    add rsp, 8
    pop rbx
    ret

judgePoint24:
    push rbx
    sub rsp, 48
    movsxd rcx, esi
    xor eax, eax
.cv:
    cmp eax, ecx
    jge .go
    movsxd rdx, eax
    mov r8d, [rdi+rdx*4]
    cvtsi2sd xmm0, r8d
    movsd [rsp+rdx*8], xmm0
    inc eax
    jmp .cv
.go:
    mov rdi, rsp
    mov esi, ecx
    call dfs679
    add rsp, 48
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
