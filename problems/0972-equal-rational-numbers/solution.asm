; LeetCode 972. Equal Rational Numbers
default rel
section .bss
pow972:  resq 20
numA972: resq 1
denA972: resq 1
numB972: resq 1
denB972: resq 1
section .text
global isRationalEqual

; bool isRationalEqual(char *s, char *t)
isRationalEqual:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13, rsi
    ; 预置 10 的幂
    lea rdi, [rel pow972]
    mov rax, 1
    mov ecx, 20
.fill:
    mov [rdi], rax
    add rdi, 8
    imul rax, rax, 10
    loop .fill
    mov rdi, r12
    lea rsi, [rel numA972]
    call parse972
    mov rdi, r13
    lea rsi, [rel numB972]
    call parse972
    mov rdi, [rel numA972]
    mov rsi, [rel denA972]
    call reduce972
    mov [rel numA972], rax
    mov [rel denA972], rdx
    mov rdi, [rel numB972]
    mov rsi, [rel denB972]
    call reduce972
    mov [rel numB972], rax
    mov [rel denB972], rdx
    mov eax, 1
    mov rcx, [rel numA972]
    cmp rcx, [rel numB972]
    jne .no
    mov rcx, [rel denA972]
    cmp rcx, [rel denB972]
    jne .no
    jmp .out
.no:
    xor eax, eax
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; parse972(s, out)：out[0] = 分子，out[1] = 分母
parse972:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r15, rsi               ; out
    mov rsi, rdi               ; 游标
    xor ebx, ebx               ; 整数部分
.ip:
    movzx eax, byte [rsi]
    cmp al, '0'
    jb .ipd
    cmp al, '9'
    ja .ipd
    imul rbx, rbx, 10
    sub eax, '0'
    add rbx, rax
    inc rsi
    jmp .ip
.ipd:
    xor r12d, r12d             ; 非循环小数部分
    xor r13d, r13d             ; k
    xor r14d, r14d             ; 循环节
    xor ebp, ebp               ; p
    cmp byte [rsi], '.'
    jne .plain
    inc rsi
.pf:
    movzx eax, byte [rsi]
    cmp al, '0'
    jb .pfd
    cmp al, '9'
    ja .pfd
    imul r12, r12, 10
    sub eax, '0'
    add r12, rax
    inc r13d
    inc rsi
    jmp .pf
.pfd:
    cmp byte [rsi], '('
    jne .calc
    inc rsi
.rf:
    movzx eax, byte [rsi]
    cmp al, '0'
    jb .rfd
    cmp al, '9'
    ja .rfd
    imul r14, r14, 10
    sub eax, '0'
    add r14, rax
    inc ebp
    inc rsi
    jmp .rf
.rfd:
.calc:
    lea rcx, [rel pow972]
    mov r8, [rcx + r13*8]      ; 10^k
    test ebp, ebp
    jz .norep
    mov r9, [rcx + rbp*8]
    dec r9                     ; 10^p - 1
    imul r8, r9                ; 分母
    mov rax, r12
    imul rax, r9
    add rax, r14
    jmp .num
.norep:
    mov rax, r12
.num:
    mov r10, rbx
    imul r10, r8
    add rax, r10
    mov [r15], rax
    mov [r15+8], r8
    jmp .ret
.plain:
    mov [r15], rbx
    mov qword [r15+8], 1
.ret:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; reduce972(num, den) -> rax = num/g, rdx = den/g
reduce972:
    push rbx
    push r12
    push r13
    mov rbx, rdi
    mov r12, rsi
    call gcd972
    mov r13, rax
    mov rax, r12
    xor edx, edx
    div r13
    mov r12, rax               ; den/g
    mov rax, rbx
    xor edx, edx
    div r13
    mov rdx, r12
    pop r13
    pop r12
    pop rbx
    ret

gcd972:
    mov rax, rdi
    mov rcx, rsi
.gl:
    test rcx, rcx
    jz .gd
    xor edx, edx
    div rcx
    mov rax, rcx
    mov rcx, rdx
    jmp .gl
.gd:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits