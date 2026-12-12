; LeetCode 217. Contains Duplicate
; bool containsDuplicate(int *nums, int numsSize)
; 开放寻址哈希表：把元素按乘法散列落到 2^20 个槽位，线性探测检查是否重复。
;
; System V AMD64 ABI

default rel

section .bss
align 8
cd_used:
    resb 1048576
cd_keys:
    resq 1048576

section .text
global containsDuplicate
containsDuplicate:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel cd_used]
    mov     rdi, r14
    mov     ecx, 1048576
    xor     eax, eax
    rep     stosb
    lea     r15, [rel cd_keys]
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
    jmp     .next
.occupied:
    cmp     qword [r15 + r8 * 8], rax
    je      .dup
    inc     r8
    and     r8, 1048575
    jmp     .probe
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
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
