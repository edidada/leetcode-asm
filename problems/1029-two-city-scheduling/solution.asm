; LeetCode 1029. Two City Scheduling
; int twoCitySchedCost(int** costs, int costsSize, int* costsColSize)
;
; 先假设全部去 B，再挑 n/2 个人改去 A，改动的收益是 costB-costA，
; 按该收益从大到小取前 n/2 个。这里用下标插入排序实现。

section .bss
align 4
tcs_idx: resd 256

section .text
global twoCitySchedCost
twoCitySchedCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, esi
    shr     r13d, 1
    lea     rdi, [rel tcs_idx]
    xor     ecx, ecx
.ini:
    cmp     ecx, r12d
    jge     .inid
    mov     [rdi + rcx*4], ecx
    inc     ecx
    jmp     .ini
.inid:
    mov     r14d, 1
.is:
    cmp     r14d, r12d
    jge     .isd
    mov     eax, [rdi + r14*4]
    movsxd  r8, eax
    mov     r9, [rbx + r8*8]
    mov     r10d, [r9]
    sub     r10d, [r9 + 4]
    mov     ecx, r14d
    dec     ecx
.si:
    test    ecx, ecx
    js      .sip
    mov     edx, [rdi + rcx*4]
    movsxd  r11, edx
    mov     r9, [rbx + r11*8]
    mov     r15d, [r9]
    sub     r15d, [r9 + 4]
    cmp     r15d, r10d
    jle     .sip
    mov     [rdi + rcx*4 + 4], edx
    dec     ecx
    jmp     .si
.sip:
    inc     ecx
    mov     [rdi + rcx*4], eax
    inc     r14d
    jmp     .is
.isd:
    xor     r14d, r14d
    xor     ecx, ecx
.sum:
    cmp     ecx, r12d
    jge     .sumd
    mov     eax, [rdi + rcx*4]
    movsxd  rax, eax
    mov     r9, [rbx + rax*8]
    cmp     ecx, r13d
    jl      .ca
    add     r14d, [r9 + 4]
    jmp     .sn
.ca:
    add     r14d, [r9]
.sn:
    inc     ecx
    jmp     .sum
.sumd:
    mov     eax, r14d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits