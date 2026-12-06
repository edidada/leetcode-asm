; LeetCode 1426. Counting Elements
; int countElements(int *arr, int arrSize)
; 用布尔表记录出现过的值，统计满足 x+1 也出现过的 x 的个数。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

default rel

section .bss
align 1
count_seen:
    resb 1002

section .text
global countElements
countElements:
    lea     r8, [rel count_seen]
    xor     ecx, ecx
.zero:
    cmp     ecx, 1002
    jge     .mark_setup
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.mark_setup:
    xor     ecx, ecx
.mark:
    cmp     ecx, esi
    jge     .count_setup
    mov     edx, dword [rdi + rcx*4]
    mov     byte [r8 + rdx], 1
    inc     ecx
    jmp     .mark

.count_setup:
    xor     eax, eax
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    cmp     byte [r8 + rdx + 1], 0
    je      .next
    inc     eax
.next:
    inc     ecx
    jmp     .count
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
