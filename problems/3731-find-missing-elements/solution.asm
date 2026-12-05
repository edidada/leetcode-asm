; LeetCode 3731. Find Missing Elements
; int *findMissingElements(int *nums, int numsSize, int *returnSize)
; 标记出现过的值，再扫描 [min, max] 区间收集缺失元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize, 返回值 rax

default rel

section .bss
find_missing_seen:
    resb 101
align 4
find_missing_result:
    resd 100

section .text
global findMissingElements
findMissingElements:
    lea     r8, [rel find_missing_seen]

    xor     ecx, ecx
.zero:
    cmp     ecx, 101
    jge     .scan
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.scan:
    mov     eax, dword [rdi]
    mov     r9d, eax                ; min
    mov     r10d, eax               ; max
    xor     ecx, ecx

.mark_loop:
    cmp     ecx, esi
    jge     .collect
    mov     eax, dword [rdi + rcx*4]
    mov     byte [r8 + rax], 1
    cmp     eax, r9d
    jge     .check_max
    mov     r9d, eax

.check_max:
    cmp     eax, r10d
    jle     .next_mark
    mov     r10d, eax

.next_mark:
    inc     ecx
    jmp     .mark_loop

.collect:
    lea     r11, [rel find_missing_result]
    xor     ecx, ecx                ; result count
    mov     eax, r9d
    inc     eax                     ; x = min + 1

.collect_loop:
    cmp     eax, r10d
    jge     .done
    cmp     byte [r8 + rax], 0
    jne     .skip
    mov     dword [r11 + rcx*4], eax
    inc     ecx

.skip:
    inc     eax
    jmp     .collect_loop

.done:
    mov     dword [rdx], ecx
    mov     rax, r11
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
