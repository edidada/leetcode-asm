; LeetCode 808. Soup Servings
default rel
section .bss
memo808: resq 40401
section .text
global soupServings

; double soupServings(int n)
; 以 25ml 为单位做记忆化搜索；n 很大时概率收敛到 1。
soupServings:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov eax, edi
    cmp eax, 4800
    jl .small
    mov rax, 0x3FF0000000000000
    movq xmm0, rax
    jmp .out
.small:
    add eax, 24
    xor edx, edx
    mov ecx, 25
    div ecx
    mov r12d, eax              ; a = (n+24)/25
    mov r13d, eax              ; b
    ; memo 全部置 -1.0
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
    mov edi, r12d
    mov esi, r13d
    call soup808
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; double soup808(int a, int b)
soup808:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12d, edi
    mov r13d, esi
    test r12d, r12d
    jg .check_b
    test r13d, r13d
    jg .ret_one
    mov rax, 0x3FE0000000000000
    movq xmm0, rax
    jmp .out
.ret_one:
    mov rax, 0x3FF0000000000000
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
    movsd xmm0, [r15 + rax*8]
    comisd xmm0, [rel half808]
    ja .out                     ; > -0.5 即为已计算
    ; 四个分支求和
    xorpd xmm6, xmm6
    mov edi, r12d
    sub edi, 4
    jns .p1
    xor edi, edi
.p1:
    mov esi, r13d
    call soup808
    addsd xmm6, xmm0
    mov edi, r12d
    sub edi, 3
    jns .p2
    xor edi, edi
.p2:
    mov esi, r13d
    sub esi, 1
    jns .p2b
    xor esi, esi
.p2b:
    call soup808
    addsd xmm6, xmm0
    mov edi, r12d
    sub edi, 2
    jns .p3
    xor edi, edi
.p3:
    mov esi, r13d
    sub esi, 2
    jns .p3b
    xor esi, esi
.p3b:
    call soup808
    addsd xmm6, xmm0
    mov edi, r12d
    sub edi, 1
    jns .p4
    xor edi, edi
.p4:
    mov esi, r13d
    sub esi, 3
    jns .p4b
    xor esi, esi
.p4b:
    call soup808
    addsd xmm6, xmm0
    mov rax, 0x3FD0000000000000
    movq xmm1, rax
    mulsd xmm6, xmm1
    lea r15, [rel memo808]
    mov eax, r12d
    imul eax, 201
    add eax, r13d
    movsd [r15 + rax*8], xmm6
    movapd xmm0, xmm6
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .rodata
align 8
half808: dq 0xBFF0000000000000

section .note.GNU-stack noalloc noexec nowrite progbits