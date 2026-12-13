global calcEquation

section .bss
nm399: resq 90
ne399: resd 1
adj399: resq 8100
res399: resq 105

section .rodata
one399: dq 0x3FF0000000000000
neg399: dq 0xBFF0000000000000

section .text
; rdi = name -> eax index (add if new)
addnm399:
    push rbx
    xor ebx, ebx
.scan:
    mov ecx, [rel ne399]
    cmp ebx, ecx
    jge .new
    lea rax, [rel nm399]
    mov rsi, [rax+rbx*8]
    mov r8, rdi
    mov r9, rsi
.cmp:
    movzx eax, byte [r8]
    movzx ecx, byte [r9]
    cmp eax, ecx
    jne .neq
    test eax, eax
    jz .found
    inc r8
    inc r9
    jmp .cmp
.neq:
    inc ebx
    jmp .scan
.found:
    mov eax, ebx
    pop rbx
    ret
.new:
    lea rax, [rel nm399]
    mov ecx, [rel ne399]
    mov [rax+rcx*8], rdi
    inc ecx
    mov [rel ne399], ecx
    mov eax, ecx
    dec eax
    pop rbx
    ret

; rdi = name -> eax index or -1
idx399:
    push rbx
    push rbp
    push r12
    mov r12, rdi
    xor ebx, ebx
.l:
    mov eax, [rel ne399]
    cmp ebx, eax
    jge .nf
    lea rax, [rel nm399]
    mov rdi, [rax+rbx*8]
    mov rsi, r12
.ck:
    movzx eax, byte [rdi]
    movzx ecx, byte [rsi]
    cmp eax, ecx
    jne .nx
    test eax, eax
    jz .f
    inc rdi
    inc rsi
    jmp .ck
.nx:
    inc ebx
    jmp .l
.f:
    mov eax, ebx
    pop r12
    pop rbp
    pop rbx
    ret
.nf:
    mov eax, -1
    pop r12
    pop rbp
    pop rbx
    ret

calcEquation:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov r12, rdi
    mov r13d, esi
    mov [rsp+8], rcx
    mov r14, r9
    mov eax, [rsp+112]
    mov [rsp+16], eax
    mov rax, [rsp+120]
    mov [rsp+24], rax
    mov dword [rel ne399], 0
    xor ebx, ebx
.cn:
    cmp ebx, r13d
    jge .cnd
    mov rax, [r12+rbx*8]
    mov rdi, [rax]
    call addnm399
    mov rax, [r12+rbx*8]
    mov rdi, [rax+8]
    call addnm399
    inc ebx
    jmp .cn
.cnd:
    mov r15d, [rel ne399]
    lea rdi, [rel adj399]
    xor eax, eax
    mov ecx, 8100
    rep stosq
    xor ebx, ebx
.dg:
    cmp ebx, r15d
    jge .dgd
    mov eax, ebx
    imul eax, r15d
    add eax, ebx
    movsd xmm0, [rel one399]
    lea rcx, [rel adj399]
    movsd [rcx+rax*8], xmm0
    inc ebx
    jmp .dg
.dgd:
    xor ebx, ebx
.ce:
    cmp ebx, r13d
    jge .ced
    mov rax, [r12+rbx*8]
    mov rdi, [rax]
    call idx399
    mov r8d, eax
    mov rax, [r12+rbx*8]
    mov rdi, [rax+8]
    call idx399
    mov r9d, eax
    mov rcx, [rsp+8]
    movsd xmm0, [rcx+rbx*8]
    mov eax, r8d
    imul eax, r15d
    add eax, r9d
    lea rdx, [rel adj399]
    movsd [rdx+rax*8], xmm0
    movsd xmm1, [rel one399]
    divsd xmm1, xmm0
    mov eax, r9d
    imul eax, r15d
    add eax, r8d
    movsd [rdx+rax*8], xmm1
    inc ebx
    jmp .ce
.ced:
    xor r10d, r10d
.fk:
    cmp r10d, r15d
    jge .fkd
    xor r11d, r11d
.fi:
    cmp r11d, r15d
    jge .fid
    mov eax, r11d
    imul eax, r15d
    add eax, r10d
    lea rdx, [rel adj399]
    movsd xmm0, [rdx+rax*8]
    xorpd xmm2, xmm2
    ucomisd xmm0, xmm2
    jbe .fnext
    xor ebx, ebx
.fj:
    cmp ebx, r15d
    jge .fnext
    mov eax, r10d
    imul eax, r15d
    add eax, ebx
    movsd xmm1, [rdx+rax*8]
    ucomisd xmm1, xmm2
    jbe .fjnext
    mov eax, r11d
    imul eax, r15d
    add eax, ebx
    movsd xmm3, [rdx+rax*8]
    ucomisd xmm3, xmm2
    ja .fjnext
    movapd xmm3, xmm0
    mulsd xmm3, xmm1
    movsd [rdx+rax*8], xmm3
.fjnext:
    inc ebx
    jmp .fj
.fnext:
    inc r11d
    jmp .fi
.fid:
    inc r10d
    jmp .fk
.fkd:
    mov eax, [rsp+16]
    mov [rel res399], eax
    xor ebx, ebx
.q:
    mov eax, [rsp+16]
    cmp ebx, eax
    jge .qd
    mov rax, [r14+rbx*8]
    mov rdi, [rax]
    call idx399
    mov r8d, eax
    mov rax, [r14+rbx*8]
    mov rdi, [rax+8]
    call idx399
    mov r9d, eax
    movsd xmm0, [rel neg399]
    test r8d, r8d
    js .qset
    test r9d, r9d
    js .qset
    mov eax, r8d
    imul eax, r15d
    add eax, r9d
    lea rdx, [rel adj399]
    movsd xmm1, [rdx+rax*8]
    xorpd xmm2, xmm2
    ucomisd xmm1, xmm2
    jbe .qset
    movapd xmm0, xmm1
.qset:
    lea rdx, [rel res399]
    movsd [rdx+rbx*8], xmm0
    inc ebx
    jmp .q
.qd:
    mov rcx, [rsp+24]
    mov eax, [rsp+16]
    mov [rcx], eax
    lea rax, [rel res399]
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits