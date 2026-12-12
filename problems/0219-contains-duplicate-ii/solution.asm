; LeetCode 219. Contains Duplicate II
; bool containsNearbyDuplicate(int *nums, int numsSize, int k)
; 哈希表记录每个值最近一次出现的下标，命中时判断下标差是否不超过 k。
;
; System V AMD64 ABI

default rel

section .bss
align 8
cn_used:
    resb 1048576
cn_keys:
    resq 1048576
cn_last:
    resd 1048576

section .text
global containsNearbyDuplicate
containsNearbyDuplicate:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     ebp, edx
    lea     r14, [rel cn_used]
    mov     rdi, r14
    mov     ecx, 1048576
    xor     eax, eax
    rep     stosb
    lea     r15, [rel cn_keys]
    lea     r10, [rel cn_last]
    xor     ebx, ebx
.loop:
    cmp     ebx, r13d
    jge     .unique
    movsxd  rax, dword [r12 + rbx * 4]
    mov     r8, rax
    mov     r9, 0x9E3779B97F4A7C15
    imul    r8, r9
    shr     r8, 44
.probe:
    cmp     byte [r14 + r8], 0
    jne     .occupied
    mov     byte [r14 + r8], 1
    mov     qword [r15 + r8 * 8], rax
    mov     dword [r10 + r8 * 4], ebx
    jmp     .next
.occupied:
    cmp     qword [r15 + r8 * 8], rax
    je      .hit
    inc     r8
    and     r8, 1048575
    jmp     .probe
.hit:
    mov     ecx, ebx
    sub     ecx, dword [r10 + r8 * 4]
    cmp     ecx, ebp
    jle     .dup
    mov     dword [r10 + r8 * 4], ebx
    jmp     .next
.next:
    inc     ebx
    jmp     .loop
.dup:
    mov     eax, 1
    jmp     .out
.unique:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
