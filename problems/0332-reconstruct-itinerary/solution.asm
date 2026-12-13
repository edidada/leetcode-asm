global findItinerary

section .bss
nm332: resq 605
ef332: resd 6050
et332: resd 6050
eu332: resb 6050
so332: resd 610
ptr332: resd 610
stk332: resd 6050
out332: resd 6050
ret332: resq 6050
spt332: resd 1
ne332: resd 1

section .rodata
jfk332: db "JFK", 0

section .text
; rdi=a rsi=b -> eax -1/0/1
scmp332:
    push rbx
    mov r11, rdi
    mov rdx, rsi
.l:
    movzx eax, byte [r11]
    movzx ebx, byte [rdx]
    cmp eax, ebx
    jl .lt
    jg .gt
    test eax, eax
    jz .eq
    inc r11
    inc rdx
    jmp .l
.lt:
    mov eax, -1
    pop rbx
    ret
.gt:
    mov eax, 1
    pop rbx
    ret
.eq:
    xor eax, eax
    pop rbx
    ret

; rdi = name -> eax = index (adds if new)
addnm332:
    push rbx
    xor ebx, ebx
.scan:
    mov ecx, [rel ne332]
    cmp ebx, ecx
    jge .new
    lea rax, [rel nm332]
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
    lea rax, [rel nm332]
    mov ecx, [rel ne332]
    mov [rax+rcx*8], rdi
    inc ecx
    mov [rel ne332], ecx
    mov eax, ecx
    dec eax
    pop rbx
    ret

; rdi = name -> eax = index or -1
idx332:
    push rbx
    push rbp
    push r12
    mov r12, rdi
    xor ebx, ebx
.l:
    mov eax, [rel ne332]
    cmp ebx, eax
    jge .nf
    lea rax, [rel nm332]
    mov rdi, [rax+rbx*8]
    mov rsi, r12
    call scmp332
    test eax, eax
    jz .f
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

findItinerary:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    mov r13d, esi
    mov [rsp+8], rcx
    mov dword [rel ne332], 0
    mov dword [rel spt332], 0
    xor r14d, r14d
.nm:
    cmp r14d, r13d
    jge .nmd
    mov rax, [r12+r14*8]
    mov rdi, [rax]
    call addnm332
    mov rax, [r12+r14*8]
    mov rdi, [rax+8]
    call addnm332
    inc r14d
    jmp .nm
.nmd:
    mov ecx, 1
.s1:
    mov eax, [rel ne332]
    cmp ecx, eax
    jge .s1d
    lea r9, [rel nm332]
    mov r10, [r9+rcx*8]
    mov r8d, ecx
.s2:
    test r8d, r8d
    jle .ins
    mov rdi, [r9+r8*8-8]
    mov rsi, r10
    call scmp332
    cmp eax, 0
    jle .ins
    mov rax, [r9+r8*8-8]
    mov [r9+r8*8], rax
    dec r8d
    jmp .s2
.ins:
    mov [r9+r8*8], r10
    inc ecx
    jmp .s1
.s1d:
    lea r9, [rel ef332]
    lea r10, [rel et332]
    lea r11, [rel eu332]
    xor r14d, r14d
.eb:
    cmp r14d, r13d
    jge .ebd
    mov rax, [r12+r14*8]
    mov rdi, [rax]
    call idx332
    lea r9, [rel ef332]
    mov [r9+r14*4], eax
    mov rax, [r12+r14*8]
    mov rdi, [rax+8]
    call idx332
    lea r10, [rel et332]
    mov [r10+r14*4], eax
    lea r11, [rel eu332]
    mov byte [r11+r14], 0
    inc r14d
    jmp .eb
.ebd:
    mov ecx, 1
.e1:
    cmp ecx, r13d
    jge .e1d
    mov r8d, ecx
.e2:
    test r8d, r8d
    jle .eins
    lea r9, [rel ef332]
    mov eax, [r9+r8*4-4]
    mov edx, [r9+r8*4]
    cmp eax, edx
    jl .eins
    jg .shift
    lea r10, [rel et332]
    mov eax, [r10+r8*4-4]
    mov edx, [r10+r8*4]
    cmp eax, edx
    jle .eins
.shift:
    mov eax, [r9+r8*4-4]
    mov edx, [r9+r8*4]
    mov [r9+r8*4-4], edx
    mov [r9+r8*4], eax
    lea r10, [rel et332]
    mov eax, [r10+r8*4-4]
    mov edx, [r10+r8*4]
    mov [r10+r8*4-4], edx
    mov [r10+r8*4], eax
    lea r11, [rel eu332]
    mov al, [r11+r8-1]
    mov dl, [r11+r8]
    mov [r11+r8-1], dl
    mov [r11+r8], al
    dec r8d
    jmp .e2
.eins:
    inc ecx
    jmp .e1
.e1d:
    ; start offsets
    lea r9, [rel so332]
    xor ecx, ecx
    xor edx, edx
.o1:
    mov eax, [rel ne332]
    cmp ecx, eax
    jge .o1d
.adv:
    cmp edx, r13d
    jge .advd
    lea r11, [rel ef332]
    mov eax, [r11+rdx*4]
    cmp eax, ecx
    jge .advd
    inc edx
    jmp .adv
.advd:
    mov [r9+rcx*4], edx
    inc ecx
    jmp .o1
.o1d:
    mov edx, r13d
    mov [r9+rcx*4], edx
    ; ptr = so
    xor ecx, ecx
.cp:
    mov eax, [rel ne332]
    cmp ecx, eax
    jg .cpd
    lea r9, [rel so332]
    mov edx, [r9+rcx*4]
    lea r10, [rel ptr332]
    mov [r10+rcx*4], edx
    inc ecx
    jmp .cp
.cpd:
    lea rdi, [rel jfk332]
    call idx332
    mov [rel stk332], eax
    mov dword [rel spt332], 1
    xor r14d, r14d
.h1:
    mov eax, [rel spt332]
    test eax, eax
    jz .h1d
    lea r9, [rel stk332]
    mov ebx, [r9+rax*4-4]
    lea r10, [rel ptr332]
    mov r11d, [r10+rbx*4]
    lea r11, [rel ptr332]
    mov r11d, [r11+rbx*4]
.hv:
    lea rdx, [rel so332]
    mov ecx, [rdx+rbx*4+4]
    cmp r11d, ecx
    jge .pop
    lea r8, [rel eu332]
    cmp byte [r8+r11], 0
    je .take
    inc r11d
    lea r9, [rel ptr332]
    mov [r9+rbx*4], r11d
    jmp .h1
.take:
    mov byte [r8+r11], 1
    lea r8, [rel et332]
    mov eax, [r8+r11*4]
    inc r11d
    lea r9, [rel ptr332]
    mov [r9+rbx*4], r11d
    mov ecx, [rel spt332]
    lea r9, [rel stk332]
    mov [r9+rcx*4], eax
    inc ecx
    mov [rel spt332], ecx
    jmp .h1
.pop:
    lea r8, [rel out332]
    mov [r8+r14*4], ebx
    inc r14d
    mov ecx, [rel spt332]
    dec ecx
    mov [rel spt332], ecx
    jmp .h1
.h1d:
    mov rax, [rsp+8]
    mov [rax], r14d
    lea r8, [rel ret332]
    xor ecx, ecx
.rv:
    cmp ecx, r14d
    jge .rvd
    mov eax, r14d
    sub eax, ecx
    dec eax
    lea r9, [rel out332]
    movsxd rdx, dword [r9+rax*4]
    lea r10, [rel nm332]
    mov rdx, [r10+rdx*8]
    mov [r8+rcx*8], rdx
    inc ecx
    jmp .rv
.rvd:
    lea rax, [rel ret332]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits