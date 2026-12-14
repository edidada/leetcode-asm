; LeetCode 906. Super Palindromes
default rel
section .bss
gL906: resq 1
gR906: resq 1
section .text
global superpalindromesInRange
extern strtoull

; mkpal906(edi = prefix) -> rax = 偶数位回文, rdx = 奇数位回文
mkpal906:
    sub rsp, 32
    ; 统计位数 d
    xor ecx, ecx
    mov eax, edi
.cnt:
    test eax, eax
    jz .cntd
    xor edx, edx
    mov r9d, 10
    div r9d
    inc ecx
    jmp .cnt
.cntd:
    mov r8d, ecx                 ; d
    ; 把前缀各位按高位在前的顺序存入 [rsp+0..d-1]
    xor ecx, ecx
    mov eax, edi
.fill:
    cmp ecx, r8d
    jge .filld
    xor edx, edx
    mov r9d, 10
    div r9d
    mov r10d, r8d
    sub r10d, ecx
    dec r10d
    mov [rsp+r10], dl
    inc ecx
    jmp .fill
.filld:
    ; 偶数位：前缀 + 逆序（含全部 d 位）
    xor eax, eax
    xor ecx, ecx
.e1:
    cmp ecx, r8d
    jge .e2
    imul rax, rax, 10
    movzx r10d, byte [rsp+rcx]
    add rax, r10
    inc ecx
    jmp .e1
.e2:
    mov ecx, r8d
    dec ecx
.e3:
    cmp ecx, 0
    jl .e4
    imul rax, rax, 10
    movzx r10d, byte [rsp+rcx]
    add rax, r10
    dec ecx
    jmp .e3
.e4:
    mov r11, rax                 ; 偶数位存 r11
    ; 奇数位：前缀 + 逆序（去掉末位，d-1 位）
    xor eax, eax
    xor ecx, ecx
.o1:
    cmp ecx, r8d
    jge .o2
    imul rax, rax, 10
    movzx r10d, byte [rsp+rcx]
    add rax, r10
    inc ecx
    jmp .o1
.o2:
    mov ecx, r8d
    sub ecx, 2
.o3:
    cmp ecx, 0
    jl .o4
    imul rax, rax, 10
    movzx r10d, byte [rsp+rcx]
    add rax, r10
    dec ecx
    jmp .o3
.o4:
    mov rdx, rax
    mov rax, r11
    add rsp, 32
    ret

; isPal906(rdi = x) -> eax 1/0
isPal906:
    xor r11d, r11d
    mov r9, rdi
.l:
    test r9, r9
    jz .d
    mov rax, r9
    xor edx, edx
    mov rcx, 10
    div rcx
    imul r11, r11, 10
    add r11, rdx
    mov r9, rax
    jmp .l
.d:
    mov r8, rdi
    xor eax, eax
    cmp r11, r8
    sete al
    movzx eax, al
    ret

; chk906(rdi = root) -> eax 1/0
chk906:
    sub rsp, 8
    cmp rdi, 1000000000
    ja .no
    mov rax, rdi
    imul rax, rax
    cmp rax, [rel gL906]
    jb .no
    cmp rax, [rel gR906]
    ja .no
    mov rdi, rax
    call isPal906
    jmp .ret
.no:
    xor eax, eax
.ret:
    add rsp, 8
    ret

; superpalindromesInRange(rdi = left, rsi = right) -> eax
superpalindromesInRange:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rsi
    xor esi, esi
    mov edx, 10
    call strtoull wrt ..plt
    mov [rel gL906], rax
    mov rdi, r12
    xor esi, esi
    mov edx, 10
    call strtoull wrt ..plt
    mov [rel gR906], rax
    xor r15d, r15d
    mov ebp, 1
.loop:
    cmp ebp, 100000
    jge .done
    mov edi, ebp
    call mkpal906
    mov rbx, rdx
    mov rdi, rax
    call chk906
    add r15d, eax
    mov rdi, rbx
    call chk906
    add r15d, eax
    inc ebp
    jmp .loop
.done:
    mov eax, r15d
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
