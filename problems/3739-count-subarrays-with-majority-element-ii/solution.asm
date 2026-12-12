; LeetCode 3739. Count Subarrays With Majority Element II
; long long countMajoritySubarrays(int* nums, int numsSize, int target)
;
default rel

section .bss
align 4
bt9:    resd 200010
pr9:    resd 100005

section .text
global countMajoritySubarrays
countMajoritySubarrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    lea     rdi, [rel bt9]
    mov     ecx, 200010
    xor     eax, eax
    rep stosd
    lea     rbx, [rel pr9]
    mov     dword [rbx], 0
    xor     ecx, ecx
.pp:
    cmp     ecx, r13d
    jge     .ppd
    movsxd  rax, ecx
    movsxd  rdx, dword [rbx + rax*4]
    cmp     dword [r12 + rax*4], r14d
    jne     .neg
    inc     rdx
    jmp     .st
.neg:
    dec     rdx
.st:
    mov     [rbx + rax*4 + 4], rdx
    inc     ecx
    jmp     .pp
.ppd:
    mov     r15d, r13d
    inc     r15d
    xor     rbp, rbp
    xor     ecx, ecx
.q:
    cmp     ecx, r15d
    jge     .qd
    movsxd  rax, ecx
    movsxd  r8, dword [rbx + rax*4]
    ; 插入 P[j]
    lea     r9, [rel bt9]
    mov     eax, r8d
    add     eax, r13d
    inc     eax
    mov     r10d, eax
.ins:
    cmp     r10d, 200005
    jg      .insd
    movsxd  rdx, r10d
    add     dword [r9 + rdx*4], 1
    mov     eax, r10d
    neg     eax
    and     eax, r10d
    add     r10d, eax
    jmp     .ins
.insd:
    ; 查询 < P[j] 的个数
    lea     r9, [rel bt9]
    mov     eax, r8d
    add     eax, r13d
    mov     r10d, eax
    xor     r11d, r11d
.qq:
    test    r10d, r10d
    jle     .qqd
    movsxd  rdx, r10d
    movsxd  rax, dword [r9 + rdx*4]
    add     r11, rax
    mov     eax, r10d
    dec     eax
    and     eax, r10d
    mov     r10d, eax
    jmp     .qq
.qqd:
    add     rbp, r11
    inc     ecx
    jmp     .q
.qd:
    mov     rax, rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
