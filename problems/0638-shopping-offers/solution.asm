; LeetCode 638. Shopping Offers
default rel
section .bss
memo638: resd 1771561
price638: resq 1
sp638: resq 1
n638: resd 1
ssz638: resd 1
needs638: resq 1
section .text
global shoppingOffers

; dfs638(rdi = needs 数组) -> eax 最小花费
dfs638:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 72
    mov r12, rdi
    mov r13d, [rel n638]
    ; key = Σ needs[i] * 11^i
    xor eax, eax
    xor ecx, ecx
    mov r8d, 1
.kl:
    cmp ecx, r13d
    jge .kld
    mov edx, [r12+rcx*4]
    imul edx, r8d
    add eax, edx
    imul r8d, r8d, 11
    inc ecx
    jmp .kl
.kld:
    mov [rsp+24], eax
    cdqe
    lea rdx, [rel memo638]
    cmp dword [rdx+rax*4], -1
    je .miss
    mov eax, [rdx+rax*4]
    jmp .ret
.miss:
    ; best = Σ price[i]*needs[i]
    xor eax, eax
    xor ecx, ecx
.bl:
    cmp ecx, r13d
    jge .bld
    mov r8, [rel price638]
    mov edx, [r8+rcx*4]
    mov ebp, [r12+rcx*4]
    imul edx, ebp
    add eax, edx
    inc ecx
    jmp .bl
.bld:
    mov [rsp+32], eax
    xor r14d, r14d
.spl:
    cmp r14d, [rel ssz638]
    jge .spd
    mov r15, [rel sp638]
    movsxd rax, r14d
    mov r15, [r15+rax*8]
    xor r8d, r8d
    xor ecx, ecx
.chk:
    cmp ecx, r13d
    jge .chkd
    mov edx, [r15+rcx*4]
    test edx, edx
    jz .sk
    inc r8d
.sk:
    cmp edx, [r12+rcx*4]
    jg .nextsp
    inc ecx
    jmp .chk
.chkd:
    test r8d, r8d
    jz .nextsp
    xor ecx, ecx
.mk:
    cmp ecx, r13d
    jge .mkd
    mov edx, [r12+rcx*4]
    mov eax, [r15+rcx*4]
    sub edx, eax
    mov [rsp+rcx*4], edx
    inc ecx
    jmp .mk
.mkd:
    movsxd rdx, r13d
    mov eax, [r15+rdx*4]
    mov [rsp+56], eax
    lea rdi, [rsp]
    call dfs638
    add eax, [rsp+56]
    cmp eax, [rsp+32]
    jge .nextsp
    mov [rsp+32], eax
.nextsp:
    inc r14d
    jmp .spl
.spd:
    mov eax, [rsp+32]
    mov ecx, [rsp+24]
    movsxd rdx, ecx
    lea rcx, [rel memo638]
    mov [rcx+rdx*4], eax
.ret:
    add rsp, 72
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; shoppingOffers(int *price, int priceSize, int **special, int specialSize,
;                int *specialColSize, int *needs, int needsSize)
shoppingOffers:
    push rbx
    push r12
    sub rsp, 8
    mov [rel price638], rdi
    mov [rel n638], esi
    mov [rel sp638], rdx
    mov [rel ssz638], ecx
    mov [rel needs638], r9
    lea rdi, [rel memo638]
    mov eax, -1
    mov ecx, 1771561
    rep stosd
    mov rdi, [rel needs638]
    call dfs638
    add rsp, 8
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits