; LeetCode 502. IPO
default rel
section .bss
k502: resq 100005
h502: resd 100005
gcap502: resq 1
section .text
global findMaximizedCapital
extern qsort

; qsort 比较：按所需资本升序比较两个 project 下标
cmp502:
    mov r8, [rel gcap502]
    mov eax, [rdi]
    mov ecx, [rsi]
    mov edx, [r8 + rax*4]
    mov r9d, [r8 + rcx*4]
    cmp edx, r9d
    jl .lt
    jg .gt
    cmp eax, ecx
    jl .lt
    jg .gt
    xor eax, eax
    ret
.lt:
    mov eax, -1
    ret
.gt:
    mov eax, 1
    ret

; 大顶堆上浮：edi=位置，rsi=堆数组
up502:
    mov ecx, edi
.ul:
    test ecx, ecx
    jz .ud
    mov edx, ecx
    dec edx
    sar edx, 1
    mov eax, [rsi + rcx*4]
    mov r8d, [rsi + rdx*4]
    cmp eax, r8d
    jle .ud
    mov [rsi + rcx*4], r8d
    mov [rsi + rdx*4], eax
    mov ecx, edx
    jmp .ul
.ud:
    ret

; 大顶堆下沉：edi=堆大小，rsi=堆数组
dn502:
    xor ecx, ecx
.dl:
    lea edx, [rcx + rcx + 1]
    cmp edx, edi
    jge .dd
    lea r8d, [rdx + 1]
    cmp r8d, edi
    jge .dn
    mov eax, [rsi + r8*4]
    cmp eax, [rsi + rdx*4]
    jle .dn
    mov edx, r8d
.dn:
    mov eax, [rsi + rcx*4]
    mov r8d, [rsi + rdx*4]
    cmp eax, r8d
    jge .dd
    mov [rsi + rcx*4], r8d
    mov [rsi + rdx*4], eax
    mov ecx, edx
    jmp .dl
.dd:
    ret

; int findMaximizedCapital(int k, int w, int *profits, int profitsSize, int *capital, int capitalSize)
findMaximizedCapital:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov [rsp], rdi              ; k
    mov [rsp+8], rdx            ; profits
    mov [rsp+16], ecx           ; profitsSize
    mov [rsp+32], r8            ; capital
    mov [rsp+40], rsi           ; 当前资本 w
    mov dword [rsp+48], 0       ; 等候堆大小
    lea r12, [rel k502]
    xor ecx, ecx
.mk:
    cmp ecx, [rsp+16]
    jge .mkd
    mov [r12 + rcx*8], rcx
    inc ecx
    jmp .mk
.mkd:
    mov rax, [rsp+32]
    mov [rel gcap502], rax
    lea rdi, [rel k502]
    movsxd rsi, dword [rsp+16]
    mov edx, 8
    lea rcx, [rel cmp502]
    call qsort wrt ..plt
    mov ebx, [rsp]              ; 剩余轮数
    xor ebp, ebp                ; 已扫过的项目数
    lea r15, [rel k502]         ; 排序后的下标数组
    mov r14, [rsp+32]           ; 资本数组
    lea r13, [rel h502]         ; 等候堆
.outer:
    test ebx, ebx
    jz .fin
.pull:
    cmp ebp, [rsp+16]
    jge .pulld
    mov eax, [r15 + rbp*8]
    movsxd rdx, eax
    mov ecx, [r14 + rdx*4]
    mov edx, [rsp+40]
    cmp rcx, rdx
    ja .pulld
    mov rax, [r15 + rbp*8]
    movsxd rax, eax
    mov rcx, [rsp+8]
    mov edx, [rcx + rax*4]
    mov ecx, [rsp+48]
    mov [r13 + rcx*4], edx
    mov edi, ecx
    mov rsi, r13
    call up502
    inc dword [rsp+48]
    inc ebp
    jmp .pull
.pulld:
    mov ecx, [rsp+48]
    test ecx, ecx
    jz .fin
    mov edx, [r13]
    movsxd rdx, edx
    add [rsp+40], rdx
    dec ecx
    test ecx, ecx
    jz .popd
    mov eax, [r13 + rcx*4]
    mov [r13], eax
.popd:
    mov [rsp+48], ecx
    mov edi, ecx
    mov rsi, r13
    call dn502
    dec ebx
    jmp .outer
.fin:
    mov rax, [rsp+40]
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits