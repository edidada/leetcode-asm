; LeetCode 954. Array of Doubled Pairs
; 计数法：正数按绝对值升序与 2x 配对，负数按绝对值升序与 2x 配对，0 的个数须为偶数
default rel
section .bss
pos954: resd 100005
neg954: resd 100005
zero954: resd 1
section .text
global canReorderDoubled

; bool canReorderDoubled(int *arr, int arrSize)
canReorderDoubled:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    ; 清零计数表
    lea rdi, [rel pos954]
    xor eax, eax
    mov ecx, 100005
    rep stosd
    lea rdi, [rel neg954]
    mov ecx, 100005
    rep stosd
    mov dword [rel zero954], 0
    ; 统计
    xor ecx, ecx
.cnt:
    cmp ecx, r13d
    jge .pos
    movsxd rax, dword [r12 + rcx*4]
    test rax, rax
    jz .z
    js .neg
    lea rdx, [rel pos954]
    inc dword [rdx + rax*4]
    jmp .cnext
.neg:
    neg rax
    lea rdx, [rel neg954]
    inc dword [rdx + rax*4]
    jmp .cnext
.z:
    inc dword [rel zero954]
.cnext:
    inc ecx
    jmp .cnt
.pos:
    ; 0 的个数必须为偶数
    test dword [rel zero954], 1
    jz .p2
    xor eax, eax
    jmp .out
.p2:
    lea r14, [rel pos954]
    mov ebp, 1
.ploop:
    cmp ebp, 100000
    jg .n2
    mov eax, [r14 + rbp*4]
    test eax, eax
    jz .pnext
    lea edx, [rbp + rbp]
    cmp edx, 100000
    jg .false
    cmp [r14 + rdx*4], eax
    jl .false
    sub [r14 + rdx*4], eax
.pnext:
    inc ebp
    jmp .ploop
.n2:
    lea r14, [rel neg954]
    mov ebp, 1
.nloop:
    cmp ebp, 100000
    jg .true
    mov eax, [r14 + rbp*4]
    test eax, eax
    jz .nnext
    lea edx, [rbp + rbp]
    cmp edx, 100000
    jg .false
    cmp [r14 + rdx*4], eax
    jl .false
    sub [r14 + rdx*4], eax
.nnext:
    inc ebp
    jmp .nloop
.true:
    mov eax, 1
    jmp .out
.false:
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

section .note.GNU-stack noalloc noexec nowrite progbits
