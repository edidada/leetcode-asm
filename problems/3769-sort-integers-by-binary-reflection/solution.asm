; LeetCode 3769. Sort Integers by Binary Reflection
; int *sortByReflection(int *nums, int numsSize, int *returnSize)
; 先算出每个数的二进制反射值，再按 (反射值, 原值) 升序插入排序。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
refl_val:   resd 105
refl_orig:  resd 105

section .text
global sortByReflection
sortByReflection:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r15, rdx                ; returnSize
    lea     r11, [rel refl_val]
    lea     rbx, [rel refl_orig]

    xor     ecx, ecx
.build:
    cmp     ecx, r13d
    jge     .sort
    mov     eax, dword [r12 + rcx*4]
    mov     dword [rbx + rcx*4], eax
    xor     r9d, r9d
    mov     edx, eax
.rev:
    test    edx, edx
    jz      .rev_done
    shl     r9d, 1
    mov     r8d, edx
    and     r8d, 1
    or      r9d, r8d
    shr     edx, 1
    jmp     .rev
.rev_done:
    mov     dword [r11 + rcx*4], r9d
    inc     ecx
    jmp     .build

.sort:
    mov     ecx, 1
.ins:
    cmp     ecx, r13d
    jge     .fin
    mov     r14d, dword [r11 + rcx*4]
    mov     r10d, dword [rbx + rcx*4]
    mov     edx, ecx
    dec     edx
.shift:
    js      .place
    mov     eax, dword [r11 + rdx*4]
    cmp     eax, r14d
    jl      .place
    jg      .move
    mov     eax, dword [rbx + rdx*4]
    cmp     eax, r10d
    jle     .place
.move:
    mov     eax, dword [r11 + rdx*4]
    mov     dword [r11 + rdx*4 + 4], eax
    mov     eax, dword [rbx + rdx*4]
    mov     dword [rbx + rdx*4 + 4], eax
    dec     edx
    jmp     .shift
.place:
    inc     edx
    movsxd  rax, edx
    mov     dword [r11 + rax*4], r14d
    mov     dword [rbx + rax*4], r10d
    inc     ecx
    jmp     .ins

.fin:
    mov     dword [r15], r13d
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits