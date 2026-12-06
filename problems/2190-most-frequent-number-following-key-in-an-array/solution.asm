; LeetCode 2190. Most Frequent Number Following Key In an Array
; int mostFrequent(int *nums, int numsSize, int key)
; 遍历数组，当 nums[i] == key 时统计 nums[i + 1] 的出现次数，
; 返回出现次数最多的后继值。

default rel

section .bss
align 4
follow_count:
    resd 1001

section .text
global mostFrequent
mostFrequent:
    lea     r8, [rel follow_count]
    xor     ecx, ecx
.clear:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 1001
    jl      .clear

    xor     r9d, r9d                ; 最大次数
    xor     r10d, r10d              ; 最大次数对应的值
    xor     ecx, ecx                ; i
.scan:
    lea     eax, [rcx + 1]
    cmp     eax, esi
    jge     .done
    cmp     dword [rdi + rcx*4], edx
    jne     .next
    mov     eax, dword [rdi + rcx*4 + 4]
    inc     dword [r8 + rax*4]
    mov     r11d, dword [r8 + rax*4]
    cmp     r11d, r9d
    jle     .next
    mov     r9d, r11d
    mov     r10d, eax
.next:
    inc     ecx
    jmp     .scan

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
