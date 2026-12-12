; LeetCode 3524. Find X Value of Array I
; long long* resultArray(int* nums, int numsSize, int k, int* returnSize)
;
default rel

section .bss
align 8
ra_res: resq 8
ra_cur: resq 8
ra_nxt: resq 8

section .text
global resultArray
resultArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15, rcx
    lea     rbx, [rel ra_res]
    lea     rbp, [rel ra_cur]
    xor     ecx, ecx
.zi:
    cmp     ecx, 8
    jge     .zid
    mov     qword [rbx + rcx*8], 0
    mov     qword [rbp + rcx*8], 0
    inc     ecx
    jmp     .zi
.zid:
    xor     r8d, r8d
.xl:
    cmp     r8d, r13d
    jge     .xd
    movsxd  rax, r8d
    mov     eax, [r12 + rax*4]
    xor     edx, edx
    div     r14d
    mov     r9d, edx
    lea     r10, [rel ra_nxt]
    xor     ecx, ecx
.nz:
    cmp     ecx, 8
    jge     .nzd
    mov     qword [r10 + rcx*8], 0
    inc     ecx
    jmp     .nz
.nzd:
    movsxd  rax, r9d
    inc     qword [r10 + rax*8]
    xor     ecx, ecx
.rl:
    cmp     ecx, r14d
    jge     .rd
    movsxd  rax, ecx
    mov     r11, [rbp + rax*8]
    test    r11, r11
    jz      .rn
    mov     eax, ecx
    imul    eax, r9d
    xor     edx, edx
    div     r14d
    movsxd  rax, edx
    add     [r10 + rax*8], r11
.rn:
    inc     ecx
    jmp     .rl
.rd:
    xor     ecx, ecx
.acc:
    cmp     ecx, r14d
    jge     .accd
    movsxd  rax, ecx
    mov     rdx, [r10 + rax*8]
    add     [rbx + rax*8], rdx
    inc     ecx
    jmp     .acc
.accd:
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jge     .cpd
    movsxd  rax, ecx
    mov     rdx, [r10 + rax*8]
    mov     [rbp + rax*8], rdx
    inc     ecx
    jmp     .cp
.cpd:
    inc     r8d
    jmp     .xl
.xd:
    mov     [r15], r14d
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
