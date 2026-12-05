; LeetCode 1394. Find Lucky Integer in an Array
; int findLucky(int *arr, int arrSize)
; 统计 1..500 每个值出现的次数，找出「次数等于值」的最大值，否则返回 -1。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

default rel

section .bss
align 4
lucky_counts:
    resd 501

section .text
global findLucky
findLucky:
    lea     r8, [rel lucky_counts]

    xor     eax, eax                ; 清零计数
.zero:
    cmp     eax, 501
    jge     .count_init
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .scan_init
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, 1
    jl      .count_next
    cmp     eax, 500
    jg      .count_next
    inc     dword [r8 + rax*4]
.count_next:
    inc     ecx
    jmp     .count

.scan_init:
    mov     eax, -1                 ; best = -1
    mov     ecx, 500
.scan:
    cmp     ecx, 1
    jl      .done
    mov     edx, dword [r8 + rcx*4]
    cmp     edx, ecx
    jne     .scan_next
    cmp     edx, eax
    jle     .scan_next
    mov     eax, edx
.scan_next:
    dec     ecx
    jmp     .scan

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
