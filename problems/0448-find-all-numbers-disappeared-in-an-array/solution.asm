; LeetCode 448. Find All Numbers Disappeared in an Array
; int *findDisappearedNumbers(int *nums, int numsSize, int *returnSize)
; 用标记数组记录出现过的值，再收集 1..n 中未出现的数字。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
disappeared_seen:
    resb 100001
align 4
disappeared_result:
    resd 100000

section .text
global findDisappearedNumbers
findDisappearedNumbers:
    lea     r8, [rel disappeared_seen]
    mov     r10, rdi                ; nums
    mov     r11d, esi               ; n

    xor     ecx, ecx
.zero:
    cmp     ecx, r11d
    jg      .mark
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.mark:
    xor     ecx, ecx
.mark_loop:
    cmp     ecx, r11d
    jge     .collect
    mov     eax, dword [r10 + rcx*4]
    mov     byte [r8 + rax], 1
    inc     ecx
    jmp     .mark_loop

.collect:
    lea     r9, [rel disappeared_result]
    xor     eax, eax                ; result count
    mov     ecx, 1
.collect_loop:
    cmp     ecx, r11d
    jg      .done
    cmp     byte [r8 + rcx], 0
    jne     .skip
    mov     dword [r9 + rax*4], ecx
    inc     eax
.skip:
    inc     ecx
    jmp     .collect_loop

.done:
    mov     dword [rdx], eax
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
