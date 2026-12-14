; LeetCode 956. Tallest Billboard
default rel
section .bss
dpA956: resd 40005
dpB956: resd 40005
section .text
global tallestBillboard

; 下标偏移 20000，d 范围 [-20000, 20000]
%define OFF956 20000
%define MAXD956 40000

; tallestBillboard(rdi = rods, esi = n) -> eax
tallestBillboard:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    mov r13d, esi
    lea r14, [rel dpA956]
    lea r15, [rel dpB956]
    xor ecx, ecx
.fa:
    cmp ecx, 40005
    jge .fa2
    mov dword [r14+rcx*4], -1
    inc ecx
    jmp .fa
.fa2:
    mov dword [r14+OFF956*4], 0
    xor edi, edi
.rod:
    cmp edi, r13d
    jge .done
    mov esi, [r12+rdi*4]
    xor ecx, ecx
.fb:
    cmp ecx, 40005
    jge .dstart
    mov dword [r15+rcx*4], -1
    inc ecx
    jmp .fb
.dstart:
    xor ebx, ebx
.d:
    cmp ebx, MAXD956
    jg .nxtrod
    mov eax, [r14+rbx*4]
    cmp eax, -1
    je .dn
    mov edx, [r15+rbx*4]
    cmp eax, edx
    jle .tall
    mov [r15+rbx*4], eax
.tall:
    mov ecx, ebx
    add ecx, esi
    cmp ecx, MAXD956
    jg .short
    lea edx, [rax+rsi]
    mov r8d, [r15+rcx*4]
    cmp edx, r8d
    jle .short
    mov [r15+rcx*4], edx
.short:
    mov ecx, ebx
    sub ecx, esi
    cmp ecx, 0
    jl .dn
    mov r8d, [r15+rcx*4]
    cmp eax, r8d
    jle .dn
    mov [r15+rcx*4], eax
.dn:
    inc ebx
    jmp .d
.nxtrod:
    xchg r14, r15
    inc edi
    jmp .rod
.done:
    mov eax, [r14+OFF956*4]
    cmp eax, 0
    jge .ret
    xor eax, eax
.ret:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
