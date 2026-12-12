; LeetCode 2899. Last Visited Integers
; int* lastVisitedIntegers(int* nums, int numsSize, int* returnSize)
;
default rel

section .bss
align 4
st9c:   resd 100005
rs9c:   resd 100005

section .text
global lastVisitedIntegers
lastVisitedIntegers:
    push    rbx
    mov     rbx, rdx                ; returnSize
    lea     r8, [rel st9c]
    lea     r9, [rel rs9c]
    xor     r10d, r10d              ; 栈深
    xor     r11d, r11d              ; 答案个数
    xor     eax, eax                ; 连续 -1 计数
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .ld
    movsxd  rdx, ecx
    mov     edx, [rdi + rdx*4]
    test    edx, edx
    js      .neg
    mov     [r8 + r10*4], edx
    inc     r10d
    xor     eax, eax
    jmp     .nx
.neg:
    inc     eax
    mov     edx, -1
    cmp     eax, r10d
    jg      .push
    mov     edx, r10d
    sub     edx, eax
    movsxd  rdx, edx
    mov     edx, [r8 + rdx*4]
.push:
    mov     [r9 + r11*4], edx
    inc     r11d
.nx:
    inc     ecx
    jmp     .l
.ld:
    mov     dword [rbx], r11d
    lea     rax, [rel rs9c]
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
