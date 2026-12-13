; LeetCode 952. Largest Component Size by Common Factor
default rel
section .bss
spf952: resd 100001              ; 最小质因子表（0 表示未建）
rep952: resd 100001              ; 每个质因子首次出现的下标
par952: resd 20001               ; 并查集父指针
sz952:  resd 20001               ; 并查集大小
section .text
global largestComponentSize

; int largestComponentSize(int *nums, int numsSize)
largestComponentSize:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi                    ; nums
    mov r13d, esi                   ; n
    lea r14, [rel spf952]
    cmp dword [r14+8], 0            ; spf[2] 已建则跳过筛
    jne .nosieve
    mov ebx, 2
.si:
    cmp ebx, 100000
    ja .sd
    mov eax, [r14+rbx*4]
    test eax, eax
    jnz .snext
    mov [r14+rbx*4], ebx
    mov eax, ebx
    imul eax, ebx
    cmp eax, 100000
    ja .snext
    mov r15d, eax
.sm:
    cmp r15d, 100000
    ja .snext
    cmp dword [r14+r15*4], 0
    jne .smc
    mov [r14+r15*4], ebx
.smc:
    add r15d, ebx
    jmp .sm
.snext:
    inc ebx
    jmp .si
.sd:
.nosieve:
    lea r15, [rel rep952]
    xor ecx, ecx
.r1:
    cmp ecx, 100001
    jge .rd
    mov dword [r15+rcx*4], -1
    inc ecx
    jmp .r1
.rd:
    lea rbx, [rel par952]
    lea rbp, [rel sz952]
    xor ecx, ecx
.p1:
    cmp ecx, r13d
    jge .pd
    mov [rbx+rcx*4], ecx
    mov dword [rbp+rcx*4], 1
    inc ecx
    jmp .p1
.pd:
    mov [rsp], r15                  ; rep base
    mov [rsp+8], r14                ; spf base
    xor r15d, r15d
.ml:
    cmp r15d, r13d
    jge .md
    mov eax, [r12 + r15*4]
    mov [rsp+16], eax               ; v
.w:
    mov eax, [rsp+16]
    cmp eax, 1
    jbe .mn
    mov rcx, [rsp+8]
    mov ecx, [rcx + rax*4]          ; p = spf[v]
.dv:
    mov eax, [rsp+16]
    xor edx, edx
    div ecx
    test edx, edx
    jnz .dvd
    mov [rsp+16], eax
    jmp .dv
.dvd:
    mov rdi, [rsp]
    mov edx, [rdi + rcx*4]          ; 该质因子首次出现的下标
    cmp edx, -1
    jne .u
    mov [rdi + rcx*4], r15d
    jmp .w
.u:
    mov edi, r15d
    mov esi, edx
    call union952
    jmp .w
.mn:
    inc r15d
    jmp .ml
.md:
    mov dword [rsp+24], 0           ; best
    xor r15d, r15d
.f:
    cmp r15d, r13d
    jge .fdone
    mov edi, r15d
    call find952
    lea rdx, [rel sz952]
    mov eax, [rdx+rax*4]
    cmp eax, [rsp+24]
    jle .fn
    mov [rsp+24], eax
.fn:
    inc r15d
    jmp .f
.fdone:
    mov eax, [rsp+24]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; find952(x) -> 根下标
find952:
    lea rcx, [rel par952]
.fl:
    mov edx, [rcx+rax*4]
    cmp edx, eax
    je .fd
    mov r8d, [rcx+rdx*4]            ; 路径折半
    mov [rcx+rax*4], r8d
    mov eax, r8d
    jmp .fl
.fd:
    ret

; union952(a, b)：按大小合并
union952:
    push rbx
    push rbp
    sub rsp, 8
    mov ebx, edi
    mov ebp, esi
    mov eax, ebx
    call find952
    mov ebx, eax
    mov eax, ebp
    call find952
    cmp ebx, eax
    je .ud
    lea rcx, [rel sz952]
    lea rdx, [rel par952]
    mov r8d, [rcx+rax*4]
    mov r9d, [rcx+rbx*4]
    cmp r9d, r8d
    jge .ua
    mov [rdx+rbx*4], eax
    add [rcx+rax*4], r9d
    jmp .ud
.ua:
    mov [rdx+rax*4], ebx
    add [rcx+rbx*4], r8d
.ud:
    add rsp, 8
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits