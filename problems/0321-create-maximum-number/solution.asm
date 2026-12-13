global maxNumber

section .bss
sa321: resd 505
sb321: resd 505
cur321: resd 1012
best321: resd 1012

section .text
; rdi=nums, esi=n, edx=k, rcx=out : max subsequence of length k
ms321:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13d, esi
    mov r14d, edx
    mov r15, rcx
    xor ebx, ebx
    xor ebp, ebp
.l:
    cmp ebp, r13d
    jge .d
.w:
    test ebx, ebx
    jz .push
    mov eax, ebx
    dec eax
    mov ecx, [r15+rax*4]
    mov edx, [r12+rbp*4]
    cmp ecx, edx
    jge .push
    mov ecx, ebx
    dec ecx
    mov edx, r13d
    sub edx, ebp
    add ecx, edx
    cmp ecx, r14d
    jl .push
    dec ebx
    jmp .w
.push:
    cmp ebx, r14d
    jge .next
    mov eax, [r12+rbp*4]
    mov [r15+rbx*4], eax
    inc ebx
.next:
    inc ebp
    jmp .l
.d:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; rdi=a, esi=na, rdx=b, ecx=nb -> eax = 1/0/-1 lexicographic
cmprem321:
    xor r8d, r8d
.l:
    cmp r8d, esi
    jge .enda
    cmp r8d, ecx
    jge .endb
    mov eax, [rdi+r8*4]
    mov r9d, [rdx+r8*4]
    cmp eax, r9d
    jg .gt
    jl .lt
    inc r8d
    jmp .l
.enda:
    cmp r8d, ecx
    jge .eq
    mov eax, -1
    ret
.endb:
    mov eax, 1
    ret
.eq:
    xor eax, eax
    ret
.gt:
    mov eax, 1
    ret
.lt:
    mov eax, -1
    ret

; rdi=a, esi=na, rdx=b, ecx=nb, r8=out
merge321:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    mov r13d, esi
    mov r14, rdx
    mov r15d, ecx
    mov rbp, r8
    mov qword [rsp], 0
    mov qword [rsp+8], 0
    mov qword [rsp+16], 0
.loop:
    mov eax, [rsp]
    cmp eax, r13d
    jge .onlyb
    mov ecx, [rsp+8]
    cmp ecx, r15d
    jge .onlya
    lea rdi, [r12+rax*4]
    mov esi, r13d
    sub esi, eax
    lea rdx, [r14+rcx*4]
    mov ecx, r15d
    sub ecx, [rsp+8]
    call cmprem321
    test eax, eax
    jl .takeb
.onlya:
    mov eax, [rsp]
    mov ecx, [r12+rax*4]
    mov edx, [rsp+16]
    mov [rbp+rdx*4], ecx
    inc dword [rsp+16]
    inc dword [rsp]
    jmp .chk
.takeb:
    mov eax, [rsp+8]
    mov ecx, [r14+rax*4]
    mov edx, [rsp+16]
    mov [rbp+rdx*4], ecx
    inc dword [rsp+16]
    inc dword [rsp+8]
    jmp .chk
.onlyb:
    mov eax, [rsp+8]
    cmp eax, r15d
    jge .done
    jmp .takeb
.chk:
    jmp .loop
.done:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; rdi=cur, rsi=best, edx=len -> eax 1 if cur>best
cmpbest321:
    xor r8d, r8d
.l:
    cmp r8d, edx
    jge .eq
    mov eax, [rdi+r8*4]
    mov ecx, [rsi+r8*4]
    cmp eax, ecx
    jg .gt
    jl .lt
    inc r8d
    jmp .l
.eq:
    xor eax, eax
    ret
.gt:
    mov eax, 1
    ret
.lt:
    mov eax, -1
    ret

maxNumber:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 72
    mov [rsp], rdi            ; nums1
    mov [rsp+8], rsi          ; m
    mov [rsp+16], rdx         ; nums2
    mov [rsp+24], rcx         ; n
    mov [rsp+32], r8          ; k
    mov [rsp+40], r9          ; returnSize
    mov qword [rsp+48], 0     ; best valid flag
    mov dword [rsp+68], -1    ; best length
    mov eax, r8d
    mov [rsp+56], eax         ; total length = k
    xor r14d, r14d
.kl:
    mov eax, r14d
    cmp eax, [rsp+56]
    jg .kd
    mov eax, r14d
    sub eax, [rsp+24]
    jge .lo
    xor eax, eax
.lo:
    mov [rsp+60], eax         ; lo bound
    mov eax, r14d
    cmp eax, [rsp+8]
    jle .hi
    mov eax, [rsp+8]
.hi:
    mov [rsp+64], eax         ; hi bound
    mov r13d, [rsp+60]
.k1l:
    cmp r13d, [rsp+64]
    jg .k1d
    mov rdi, [rsp]
    mov esi, [rsp+8]
    mov edx, r13d
    lea rcx, [rel sa321]
    call ms321
    mov rdi, [rsp+16]
    mov esi, [rsp+24]
    mov edx, r14d
    sub edx, r13d
    lea rcx, [rel sb321]
    call ms321
    lea rdi, [rel sa321]
    mov esi, r13d
    lea rdx, [rel sb321]
    mov ecx, r14d
    sub ecx, r13d
    lea r8, [rel cur321]
    call merge321
    mov eax, [rsp+68]
    cmp eax, r14d
    jne .copy
    lea rdi, [rel cur321]
    lea rsi, [rel best321]
    mov edx, r14d
    call cmpbest321
    test eax, eax
    jle .nextk
.copy:
    lea rsi, [rel cur321]
    lea rdi, [rel best321]
    mov ecx, r14d
.cp:
    test ecx, ecx
    jz .cpd
    mov eax, [rsi]
    mov [rdi], eax
    add rsi, 4
    add rdi, 4
    dec ecx
    jmp .cp
.cpd:
    mov [rsp+68], r14d
    mov qword [rsp+48], 1
.nextk:
    inc r13d
    jmp .k1l
.k1d:
    inc r14d
    jmp .kl
.kd:
    mov rax, [rsp+40]
    mov ecx, [rsp+56]
    mov [rax], ecx
    lea rax, [rel best321]
    add rsp, 72
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits