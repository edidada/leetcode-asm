; LeetCode 2150. Find All Lonely Numbers in the Array
; int *findLonely(int *nums, int numsSize, int *returnSize)
; 统计每个值出现的次数。x 是孤独数当且仅当 count[x] == 1
; 且 x - 1、x + 1 都没有出现过。

default rel

%define MAX_VALUE 100000

section .bss
align 4
lonely_count:
    resd MAX_VALUE + 2
lonely_result:
    resd MAX_VALUE

section .text
global findLonely
findLonely:
    lea     r8, [rel lonely_count]
    xor     ecx, ecx
.clear:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, MAX_VALUE + 2
    jl      .clear

    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .scan
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.scan:
    lea     r9, [rel lonely_result]
    xor     r10d, r10d              ; 结果长度
    xor     ecx, ecx                ; x = 0..MAX_VALUE
.scan_loop:
    cmp     ecx, MAX_VALUE + 1
    jge     .done
    cmp     dword [r8 + rcx*4], 1
    jne     .next
    test    ecx, ecx
    jz      .no_left
    cmp     dword [r8 + rcx*4 - 4], 0
    jne     .next
.no_left:
    cmp     ecx, MAX_VALUE
    jge     .no_right
    cmp     dword [r8 + rcx*4 + 4], 0
    jne     .next
.no_right:
    mov     dword [r9 + r10*4], ecx
    inc     r10d
.next:
    inc     ecx
    jmp     .scan_loop

.done:
    mov     dword [rdx], r10d
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
