global numberToWords

section .rodata
zword273: db "Zero",0
w273_0: db 0
w273_1: db "One",0
w273_2: db "Two",0
w273_3: db "Three",0
w273_4: db "Four",0
w273_5: db "Five",0
w273_6: db "Six",0
w273_7: db "Seven",0
w273_8: db "Eight",0
w273_9: db "Nine",0
w273_10: db "Ten",0
w273_11: db "Eleven",0
w273_12: db "Twelve",0
w273_13: db "Thirteen",0
w273_14: db "Fourteen",0
w273_15: db "Fifteen",0
w273_16: db "Sixteen",0
w273_17: db "Seventeen",0
w273_18: db "Eighteen",0
w273_19: db "Nineteen",0
t273_0: db 0
t273_2: db "Twenty",0
t273_3: db "Thirty",0
t273_4: db "Forty",0
t273_5: db "Fifty",0
t273_6: db "Sixty",0
t273_7: db "Seventy",0
t273_8: db "Eighty",0
t273_9: db "Ninety",0
h273: db " Hundred",0
q273_0: db " Billion",0
q273_1: db " Million",0
q273_2: db " Thousand",0
q273_3: db 0

section .data
ones273: dq w273_0,w273_1,w273_2,w273_3,w273_4,w273_5,w273_6,w273_7,w273_8,w273_9
         dq w273_10,w273_11,w273_12,w273_13,w273_14,w273_15,w273_16,w273_17,w273_18,w273_19
tens273: dq t273_0,t273_0,t273_2,t273_3,t273_4,t273_5,t273_6,t273_7,t273_8,t273_9
suf273: dq q273_0,q273_1,q273_2,q273_3

section .bss
res273: resb 600

section .text
app273:
    push rbx
    mov rbx, rsi
.l:
    mov al, [rdi]
    test al, al
    jz .e
    mov [rbx], al
    inc rbx
    inc rdi
    jmp .l
.e:
    mov rax, rbx
    pop rbx
    ret

w273:
    push rbx
    push rbp
    push r12
    mov ebx, edi
    mov r12, rsi
    cmp ebx, 100
    jb .lt100
    mov eax, ebx
    xor edx, edx
    mov ecx, 100
    div ecx
    mov ebp, edx
    lea rdx, [rel ones273]
    mov rdi, [rdx+rax*8]
    mov rsi, r12
    call app273
    mov r12, rax
    lea rdi, [rel h273]
    mov rsi, r12
    call app273
    mov r12, rax
    mov ebx, ebp
    test ebx, ebx
    jz .fin
    mov byte [r12], 32
    inc r12
.lt100:
    cmp ebx, 20
    jb .lt20
    mov eax, ebx
    xor edx, edx
    mov ecx, 10
    div ecx
    mov ebp, edx
    lea rdx, [rel tens273]
    mov rdi, [rdx+rax*8]
    mov rsi, r12
    call app273
    mov r12, rax
    test ebp, ebp
    jz .fin
    mov byte [r12], 32
    inc r12
    lea rdx, [rel ones273]
    mov rdi, [rdx+rbp*8]
    mov rsi, r12
    call app273
    mov r12, rax
    jmp .fin
.lt20:
    lea rdx, [rel ones273]
    mov rdi, [rdx+rbx*8]
    mov rsi, r12
    call app273
    mov r12, rax
.fin:
    mov rax, r12
    pop r12
    pop rbp
    pop rbx
    ret

numberToWords:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    sub rsp, 32
    mov ebx, edi
    test ebx, ebx
    jnz .nz
    lea rdi, [rel zword273]
    lea rsi, [rel res273]
    call app273
    mov byte [rax], 0
    lea rax, [rel res273]
    jmp .out
.nz:
    mov eax, ebx
    xor edx, edx
    mov ecx, 1000000000
    div ecx
    mov [rsp], eax
    mov eax, edx
    xor edx, edx
    mov ecx, 1000000
    div ecx
    mov [rsp+4], eax
    mov eax, edx
    xor edx, edx
    mov ecx, 1000
    div ecx
    mov [rsp+8], eax
    mov [rsp+12], edx
    lea r12, [rel res273]
    mov byte [r12], 0
    xor r13d, r13d
.loop:
    cmp r13d, 4
    jge .fin2
    mov ebx, [rsp+r13*4]
    test ebx, ebx
    jz .next
    lea rax, [rel res273]
    cmp r12, rax
    je .nosp
    mov byte [r12], 32
    inc r12
.nosp:
    mov edi, ebx
    mov rsi, r12
    call w273
    mov r12, rax
    lea rdx, [rel suf273]
    mov rdi, [rdx+r13*8]
    mov rsi, r12
    call app273
    mov r12, rax
.next:
    inc r13d
    jmp .loop
.fin2:
    mov byte [r12], 0
    lea rax, [rel res273]
.out:
    add rsp, 32
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits