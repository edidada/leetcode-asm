; LeetCode 2164. Sort Even and Odd Indices Independently
; int *sortEvenOdd(int *nums, int numsSize, int *returnSize)
; 先把数组复制到静态缓冲区，再分别对偶数下标做升序选择排序、
; 对奇数下标做降序选择排序，元素仍留在原下标位置。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
sort_even_odd_buffer:
    resd 20000

section .text
global sortEvenOdd
sortEvenOdd:
    lea     r8, [rel sort_even_odd_buffer]
    mov     r10, rdx                ; returnSize 指针

    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .even_start
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .copy

.even_start:
    xor     ecx, ecx                ; 偶数下标，升序
.even_i:
    cmp     ecx, esi
    jge     .odd_start
    lea     r11d, [rcx + 2]
.even_j:
    cmp     r11d, esi
    jge     .even_next
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, dword [r8 + r11*4]
    jle     .even_j_next
    mov     edx, dword [r8 + r11*4]
    mov     dword [r8 + rcx*4], edx
    mov     dword [r8 + r11*4], eax
.even_j_next:
    add     r11d, 2
    jmp     .even_j
.even_next:
    add     ecx, 2
    jmp     .even_i

.odd_start:
    mov     ecx, 1                  ; 奇数下标，降序
.odd_i:
    cmp     ecx, esi
    jge     .done
    lea     r11d, [rcx + 2]
.odd_j:
    cmp     r11d, esi
    jge     .odd_next
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, dword [r8 + r11*4]
    jge     .odd_j_next
    mov     edx, dword [r8 + r11*4]
    mov     dword [r8 + rcx*4], edx
    mov     dword [r8 + r11*4], eax
.odd_j_next:
    add     r11d, 2
    jmp     .odd_j
.odd_next:
    add     ecx, 2
    jmp     .odd_i

.done:
    mov     dword [r10], esi
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
