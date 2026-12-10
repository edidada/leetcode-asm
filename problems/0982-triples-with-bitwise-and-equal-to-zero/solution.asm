; LeetCode 982. Triples with Bitwise AND Equal To Zero
; int countTriplets(int* nums, int numsSize)
;
; 先统计所有有序点对 (i,j) 的按位与值出现次数，再对每个 k 累加与其与为 0 的点对次数。

section .bss
align 8
pair: resd 65536

section .text
global countTriplets
countTriplets:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel pair]
    xor     eax, eax
    mov     ecx, 65536
    rep stosd

    xor     r13d, r13d
.oi:
    cmp     r13d, r12d
    jge     .oid
    movsxd  rax, r13d
    mov     r8d, [rbx + rax*4]
    xor     r14d, r14d
.oj:
    cmp     r14d, r12d
    jge     .ojd
    movsxd  rax, r14d
    mov     eax, [rbx + rax*4]
    and     eax, r8d
    movsxd  rdx, eax
    lea     rcx, [rel pair]
    inc     dword [rcx + rdx*4]
    inc     r14d
    jmp     .oj
.ojd:
    inc     r13d
    jmp     .oi
.oid:
    xor     r15d, r15d
    xor     r13d, r13d
.ov:
    cmp     r13d, 65536
    jge     .ovd
    lea     rcx, [rel pair]
    movsxd  rdx, r13d
    mov     eax, [rcx + rdx*4]
    test    eax, eax
    je      .nextv
    xor     r14d, r14d
.ok:
    cmp     r14d, r12d
    jge     .okd
    movsxd  rdx, r14d
    mov     ecx, [rbx + rdx*4]
    and     ecx, r13d
    jnz     .okn
    add     r15d, eax
.okn:
    inc     r14d
    jmp     .ok
.okd:
.nextv:
    inc     r13d
    jmp     .ov
.ovd:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits