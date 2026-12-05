; LeetCode 2404. Most Frequent Even Element
; int mostFrequentEven(int *nums, int numsSize)
; 统计 0..1000 中每个偶数出现次数，取出现次数最多且值最小的偶数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
mostfreq_counts:
    resd 1001

section .text
global mostFrequentEven
mostFrequentEven:
    lea     r8, [rel mostfreq_counts]
    xor     ecx, ecx
.zero:
    cmp     ecx, 1001
    jge     .scan
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.scan:
    xor     ecx, ecx
.scan_loop:
    cmp     ecx, esi
    jge     .pick
    mov     eax, dword [rdi + rcx*4]
    test    eax, 1
    jnz     .next
    inc     dword [r8 + rax*4]
.next:
    inc     ecx
    jmp     .scan_loop

.pick:
    xor     r9d, r9d                ; best count
    mov     r10d, -1                ; best value
    xor     ecx, ecx
.pick_loop:
    cmp     ecx, 1001
    jge     .done
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, r9d
    jle     .p_next                 ; 严格大于才更新，保证值最小
    mov     r9d, eax
    mov     r10d, ecx
.p_next:
    inc     ecx
    jmp     .pick_loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
