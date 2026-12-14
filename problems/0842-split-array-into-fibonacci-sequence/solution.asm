; LeetCode 842. Split Array Into Fibonacci Sequence
default rel
section .bss
gS842:   resq 1
gLen842: resd 1
gK842:   resd 1
gOut842: resd 60
section .text
global splitIntoFibonacci
extern strlen

; dfs842(edi = pos, esi = a, edx = b) -> eax 1 成功 / 0 失败
dfs842:
    sub rsp, 56
    mov [rsp+0], edi
    mov [rsp+4], esi
    mov [rsp+8], edx
    cmp edi, [rel gLen842]
    jge .succ
    ; sum = a + b，须 <= INT_MAX
    movsxd rax, esi
    movsxd rcx, edx
    add rax, rcx
    cmp rax, 2147483647
    jg .fail
    mov [rsp+12], eax
    ; 拆十进制数位到 [rsp+24]（低位在前）
    xor ecx, ecx
    lea r9, [rsp+24]
    mov eax, [rsp+12]
.dig:
    xor edx, edx
    mov r10d, 10
    div r10d
    mov [r9+rcx], dl
    inc ecx
    test eax, eax
    jnz .dig
    mov [rsp+16], ecx
    ; 逐位与 S 比对
    mov esi, [rsp+0]
    xor ecx, ecx
.cmpl:
    cmp ecx, [rsp+16]
    jge .match
    mov eax, esi
    add eax, ecx
    cmp eax, [rel gLen842]
    jge .fail
    mov rdx, [rel gS842]
    movsxd r11, eax
    movzx edx, byte [rdx+r11]
    sub edx, 48
    mov r10d, [rsp+16]
    sub r10d, ecx
    dec r10d
    lea r9, [rsp+24]
    movsxd r10, r10d
    movzx r11d, byte [r9+r10]
    cmp edx, r11d
    jne .fail
    inc ecx
    jmp .cmpl
.match:
    lea r9, [rel gOut842]
    movsxd r10, dword [rel gK842]
    mov ecx, [rsp+12]
    mov [r9+r10*4], ecx
    inc dword [rel gK842]
    mov edi, [rsp+0]
    add edi, [rsp+16]
    cmp edi, [rel gLen842]
    jge .succ
    mov esi, [rsp+8]
    mov edx, [rsp+12]
    call dfs842
    test eax, eax
    jnz .succ
    dec dword [rel gK842]
.fail:
    xor eax, eax
    add rsp, 56
    ret
.succ:
    mov eax, 1
    add rsp, 56
    ret

; pv842(edi = start, esi = end) -> eax 数值，-1 表示非法（前导零/溢出）
pv842:
    mov rax, [rel gS842]
    mov ecx, esi
    sub ecx, edi
    test ecx, ecx
    jle .err
    movsxd rdx, edi
    movzx r8d, byte [rax+rdx]
    cmp ecx, 1
    je .go
    cmp r8d, '0'
    je .err
.go:
    xor r10d, r10d
.l:
    cmp edi, esi
    jge .done
    movsxd rdx, edi
    movzx r8d, byte [rax+rdx]
    sub r8d, '0'
    mov r9d, r10d
    imul r9d, r9d, 10
    add r9d, r8d
    cmp r9d, 0
    jl .err
    mov r10d, r9d
    inc edi
    jmp .l
.done:
    mov eax, r10d
    ret
.err:
    mov eax, -1
    ret

; splitIntoFibonacci(rdi = S, rsi = returnSize) -> rax
splitIntoFibonacci:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    mov r13, rsi
    mov [rel gS842], rdi
    call strlen wrt ..plt
    mov [rel gLen842], eax
    mov ebx, 1
.li:
    mov eax, [rel gLen842]
    dec eax
    cmp ebx, eax
    jge .fail
    mov edi, 0
    mov esi, ebx
    call pv842
    cmp eax, -1
    je .lnext
    mov ebp, eax
    mov r14d, ebx
    inc r14d
.lj:
    mov eax, [rel gLen842]
    cmp r14d, eax
    jge .lnext
    mov edi, ebx
    mov esi, r14d
    call pv842
    cmp eax, -1
    je .ljnext
    mov r15d, eax
    lea rdx, [rel gOut842]
    mov [rdx], ebp
    mov [rdx+4], r15d
    mov dword [rel gK842], 2
    mov edi, r14d
    mov esi, ebp
    mov edx, r15d
    call dfs842
    test eax, eax
    jnz .found
.ljnext:
    inc r14d
    jmp .lj
.lnext:
    inc ebx
    jmp .li
.found:
    mov eax, [rel gK842]
    mov [r13], eax
    lea rax, [rel gOut842]
    jmp .ret
.fail:
    mov dword [r13], 0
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
