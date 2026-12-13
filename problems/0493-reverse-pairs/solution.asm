; LeetCode 493. Reverse Pairs
default rel
section .bss
a493: resd 50005
b493: resd 50005
p493: resq 1
section .text
global reversePairs

; 归并排序的同时统计「左边元素 > 2*右边元素」的下标对数量。
; 用 int64 计算 2*nums[j]，避免 2^31 附近的溢出。
ms493:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov ebx, edi                ; lo
    mov ebp, esi                ; hi
    mov eax, ebp
    sub eax, ebx
    cmp eax, 1
    jle .zero
    mov r12d, ebx
    add r12d, ebp
    sar r12d, 1                 ; mid
    mov edi, ebx
    mov esi, r12d
    call ms493
    mov r13, rax
    mov edi, r12d
    mov esi, ebp
    call ms493
    add r13, rax
    mov rcx, [rel p493]
    mov r14d, r12d              ; j = mid
    mov r15d, ebx               ; i = lo
.cnt:
    cmp r15d, r12d
    jge .mg
    movsxd rax, dword [rcx + r15*4]
.adv:
    cmp r14d, ebp
    jge .advd
    movsxd rdx, dword [rcx + r14*4]
    add rdx, rdx
    cmp rdx, rax
    jge .advd
    inc r14d
    jmp .adv
.advd:
    mov eax, r14d
    sub eax, r12d
    movsxd rax, eax
    add r13, rax
    inc r15d
    jmp .cnt
.mg:
    mov rcx, [rel p493]
    lea rdx, [rel b493]
    mov r14d, ebx
    mov r15d, r12d
    mov r8d, ebx
.ml:
    cmp r14d, r12d
    jge .mr
    cmp r15d, ebp
    jge .ml2
    movsxd rax, dword [rcx + r14*4]
    movsxd r9, dword [rcx + r15*4]
    cmp rax, r9
    jle .mleft
    mov dword [rdx + r8*4], r9d
    inc r15d
    inc r8d
    jmp .ml
.mleft:
    mov dword [rdx + r8*4], eax
    inc r14d
    inc r8d
    jmp .ml
.mr:
    cmp r15d, ebp
    jge .mc
    movsxd r9, dword [rcx + r15*4]
    mov dword [rdx + r8*4], r9d
    inc r15d
    inc r8d
    jmp .mr
.ml2:
    cmp r14d, r12d
    jge .mc
    movsxd rax, dword [rcx + r14*4]
    mov dword [rdx + r8*4], eax
    inc r14d
    inc r8d
    jmp .ml2
.mc:
    mov r8d, ebx
.cb:
    cmp r8d, ebp
    jge .done
    mov eax, [rdx + r8*4]
    mov [rcx + r8*4], eax
    inc r8d
    jmp .cb
.done:
    mov rax, r13
    jmp .ret
.zero:
    xor eax, eax
.ret:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; int reversePairs(int *nums, int numsSize)
reversePairs:
    push rbx
    push r12
    sub rsp, 8
    mov [rel p493], rdi
    mov ebx, esi
    xor ecx, ecx
.cp:
    cmp ecx, ebx
    jge .cpd
    mov eax, [rdi + rcx*4]
    lea rdx, [rel a493]
    mov [rdx + rcx*4], eax
    inc ecx
    jmp .cp
.cpd:
    xor edi, edi
    mov esi, ebx
    call ms493
    movsxd rax, eax
    add rsp, 8
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits