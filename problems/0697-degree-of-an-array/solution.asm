; LeetCode 697. Degree of an Array
; int findShortestSubArray(int *nums, int numsSize)
; 记录每个值的出现次数、首次和最后位置，找度数最大的最短子数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 4
degree_first:
    resd 50000
degree_count:
    resd 50000
degree_last:
    resd 50000

section .text
global findShortestSubArray
findShortestSubArray:
    lea     r8, [rel degree_first]
    lea     r9, [rel degree_count]
    lea     r10, [rel degree_last]

    xor     ecx, ecx
.init:
    mov     dword [r8 + rcx*4], -1
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    cmp     ecx, 50000
    jl      .init

    xor     ecx, ecx
    xor     r11d, r11d              ; max degree
.scan:
    cmp     ecx, esi
    jge     .find
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r9 + rax*4]
    cmp     dword [r8 + rax*4], -1
    jne     .have_first
    mov     dword [r8 + rax*4], ecx
.have_first:
    mov     dword [r10 + rax*4], ecx
    mov     edx, dword [r9 + rax*4]
    cmp     edx, r11d
    cmovg   r11d, edx
    inc     ecx
    jmp     .scan

.find:
    xor     ecx, ecx
    mov     eax, 0x7FFFFFFF
.find_loop:
    cmp     ecx, 50000
    jge     .done
    cmp     dword [r9 + rcx*4], r11d
    jne     .next
    mov     edx, dword [r10 + rcx*4]
    sub     edx, dword [r8 + rcx*4]
    inc     edx
    cmp     edx, eax
    cmovl   eax, edx
.next:
    inc     ecx
    jmp     .find_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
