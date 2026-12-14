; LeetCode 689. Maximum Sum of 3 Non-Overlapping Subarrays
default rel
section .bss
w689: resd 20005
l689: resd 20005
r689: resd 20005
section .text
global maxSumOfThreeSubarrays
extern malloc

; maxSumOfThreeSubarrays(rdi = nums, esi = n, edx = k, rcx = returnSize) -> rax
maxSumOfThreeSubarrays:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    mov r13d, esi
    mov r14d, edx
    mov [rsp+8], rcx
    mov eax, r13d
    sub eax, r14d
    inc eax
    mov [rsp+16], eax
    xor ebx, ebx
    xor ebp, ebp
.p1:
    cmp ebx, r14d
    jge .p2
    movsxd rax, ebx
    add ebp, [r12+rax*4]
    inc ebx
    jmp .p1
.p2:
    lea rdx, [rel w689]
    mov [rdx], ebp
    mov ebx, 1
.p3:
    cmp ebx, [rsp+16]
    jge .p4
    mov eax, ebx
    add eax, r14d
    dec eax
    cdqe
    mov ecx, [r12+rax*4]
    mov eax, ebx
    dec eax
    cdqe
    mov edx, [r12+rax*4]
    sub ecx, edx
    add ebp, ecx
    lea rdx, [rel w689]
    movsxd rax, ebx
    mov [rdx+rax*4], ebp
    inc ebx
    jmp .p3
.p4:
    lea r8, [rel l689]
    mov dword [r8], 0
    mov ebx, 1
.l1:
    cmp ebx, [rsp+16]
    jge .l2
    mov eax, ebx
    dec eax
    cdqe
    mov ecx, [r8+rax*4]
    lea r9, [rel w689]
    movsxd rax, ebx
    mov edx, [r9+rax*4]
    movsxd rax, ecx
    cmp edx, [r9+rax*4]
    jle .lkeep
    mov [r8+rbx*4], ebx
    jmp .lnext
.lkeep:
    mov [r8+rbx*4], ecx
.lnext:
    inc ebx
    jmp .l1
.l2:
    lea r8, [rel r689]
    mov eax, [rsp+16]
    dec eax
    movsxd rcx, eax
    mov [r8+rcx*4], eax
    mov ebx, eax
    dec ebx
.r1:
    test ebx, ebx
    jl .r2
    mov eax, ebx
    inc eax
    cdqe
    mov ecx, [r8+rax*4]
    lea r9, [rel w689]
    movsxd rax, ebx
    mov edx, [r9+rax*4]
    movsxd rax, ecx
    cmp edx, [r9+rax*4]
    jl .rkeep
    mov [r8+rbx*4], ebx
    jmp .rnext
.rkeep:
    mov [r8+rbx*4], ecx
.rnext:
    dec ebx
    jmp .r1
.r2:
    mov dword [rsp+24], -1
    mov dword [rsp+28], 0
    mov dword [rsp+32], 0
    mov dword [rsp+36], 0
    mov ebx, r14d
.m:
    mov eax, [rsp+16]
    sub eax, r14d
    cmp ebx, eax
    jge .md
    lea r9, [rel l689]
    mov ecx, ebx
    sub ecx, r14d
    movsxd rcx, ecx
    mov ecx, [r9+rcx*4]
    lea r9, [rel r689]
    mov eax, ebx
    add eax, r14d
    cdqe
    mov edx, [r9+rax*4]
    lea r9, [rel w689]
    movsxd rax, ecx
    mov ebp, [r9+rax*4]
    movsxd rax, ebx
    add ebp, [r9+rax*4]
    movsxd rax, edx
    add ebp, [r9+rax*4]
    cmp ebp, [rsp+24]
    jle .mnext
    mov [rsp+24], ebp
    mov [rsp+28], ecx
    mov [rsp+32], ebx
    mov [rsp+36], edx
.mnext:
    inc ebx
    jmp .m
.md:
    mov edi, 12
    call malloc wrt ..plt
    mov ecx, [rsp+28]
    mov [rax], ecx
    mov ecx, [rsp+32]
    mov [rax+4], ecx
    mov ecx, [rsp+36]
    mov [rax+8], ecx
    mov rdx, [rsp+8]
    mov dword [rdx], 3
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
