; LeetCode 540. Single Element in a Sorted Array
; int singleNonDuplicate(int *nums, int numsSize)
;
; 单个元素之前，每对相同元素都从偶数下标开始；之后则从奇数下标开始。

default rel

section .text

global singleNonDuplicate
singleNonDuplicate:
    xor     ecx, ecx                 ; lo
    lea     edx, [rsi - 1]           ; hi
.loop:
    cmp     ecx, edx
    jge     .done
    mov     eax, ecx
    add     eax, edx
    shr     eax, 1                   ; mid
    movsxd  r8, eax
    test    eax, 1
    jnz     .odd
    mov     r9d, [rdi + r8*4]
    mov     r10d, [rdi + r8*4 + 4]
    cmp     r9d, r10d
    je      .even_pair
    lea     edx, [rax]
    jmp     .loop
.even_pair:
    lea     ecx, [rax + 2]
    jmp     .loop
.odd:
    mov     r9d, [rdi + r8*4]
    mov     r10d, [rdi + r8*4 - 4]
    cmp     r9d, r10d
    jne     .diff
    lea     ecx, [rax + 1]
    jmp     .loop
.diff:
    lea     edx, [rax - 1]
    jmp     .loop
.done:
    movsxd  rcx, ecx
    mov     eax, [rdi + rcx*4]
    ret