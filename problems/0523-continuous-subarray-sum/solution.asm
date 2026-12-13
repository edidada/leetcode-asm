; LeetCode 523. Continuous Subarray Sum
; bool checkSubarraySum(int *nums, int numsSize, int k)
; 前缀和取模 + 哈希表记录每个余数最早出现的下标。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global checkSubarraySum
checkSubarraySum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    cmp     r13d, 2
    jl      .no
    test    r14d, r14d
    jz      .no
    lea     r15, [rel used523]
    lea     rbx, [rel key523]
    lea     rbp, [rel idx523]
    xor     ecx, ecx
.z:
    mov     dword [r15 + rcx*4], 0
    inc     ecx
    cmp     ecx, 16384
    jl      .z
    xor     r8d, r8d                ; 累计余数
    xor     r9d, r9d                ; i
    xor     r10d, r10d              ; 之前见过的下标（0 视为 -1）
    mov     r11d, -1
.loop:
    cmp     r9d, r13d
    jge     .no
    mov     eax, [r12 + r9*4]
    cdq
    idiv    r14d
    add     r8d, edx
    mov     eax, r8d
    cdq
    idiv    r14d
    mov     r8d, edx                ; r8d = 前缀余数
    mov     eax, r8d
    mov     edx, 2654435761
    imul    eax, edx
    and     eax, 16383
    mov     ecx, 8
.probe:
    cmp     dword [r15 + rax*4], 0
    je      .insert
    cmp     dword [rbx + rax*4], r8d
    je      .found
    inc     eax
    and     eax, 16383
    dec     ecx
    jnz     .probe
    jmp     .insert
.found:
    mov     edx, [rbp + rax*4]
    mov     ecx, r9d
    sub     ecx, edx
    cmp     ecx, 2
    jge     .yes
    jmp     .next
.insert:
    mov     dword [r15 + rax*4], 1
    mov     [rbx + rax*4], r8d
    mov     [rbp + rax*4], r9d
.next:
    inc     r9d
    jmp     .loop
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
used523: resd 16384
key523: resd 16384
idx523: resd 16384

section .note.GNU-stack noalloc noexec nowrite progbits