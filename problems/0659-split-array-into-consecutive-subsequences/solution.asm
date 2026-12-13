; LeetCode 659. Split Array into Consecutive Subsequences
default rel
section .bss
cnt659: resd 2005
end659: resd 2005
section .text
global isPossible

; isPossible(rdi = nums, esi = numsSize) -> al
isPossible:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov rbx, rdi
    mov r15d, esi
    lea r12, [rel cnt659]
    lea r13, [rel end659]
    xor eax, eax
    mov ecx, 2005
    mov rdi, r12
    rep stosd
    mov ecx, 2005
    mov rdi, r13
    rep stosd
    xor ecx, ecx
.fill:
    cmp ecx, r15d
    jge .filld
    movsxd rdx, ecx
    mov eax, [rbx+rdx*4]
    add eax, 1000
    cdqe
    inc dword [r12+rax*4]
    inc ecx
    jmp .fill
.filld:
    xor r14d, r14d
.vl:
    cmp r14d, 2005
    jge .vld
.wl:
    cmp dword [r12+r14*4], 0
    jle .wld
    test r14d, r14d
    jz .new
    mov eax, r14d
    dec eax
    cdqe
    cmp dword [r13+rax*4], 0
    jle .new
    dec dword [r13+rax*4]
    mov eax, r14d
    cdqe
    inc dword [r13+rax*4]
    dec dword [r12+rax*4]
    jmp .wl
.new:
    mov eax, r14d
    add eax, 2
    cmp eax, 2004
    jg .fail
    mov eax, r14d
    inc eax
    cdqe
    cmp dword [r12+rax*4], 0
    jle .fail
    mov eax, r14d
    add eax, 2
    cdqe
    cmp dword [r12+rax*4], 0
    jle .fail
    mov eax, r14d
    cdqe
    dec dword [r12+rax*4]
    mov eax, r14d
    inc eax
    cdqe
    dec dword [r12+rax*4]
    mov eax, r14d
    add eax, 2
    cdqe
    dec dword [r12+rax*4]
    inc dword [r13+rax*4]
    jmp .wl
.wld:
    inc r14d
    jmp .vl
.fail:
    xor eax, eax
    jmp .out
.vld:
    mov eax, 1
.out:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits