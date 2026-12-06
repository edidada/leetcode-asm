; LeetCode 1980. Find Unique Binary String
; char *findDifferentBinaryString(char **nums, int numsSize)
; 对角线构造：答案第 i 位取 nums[i][i] 的反码，保证与第 i 个串至少有一位不同。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
unique_binary_buffer:
    resb 32

section .text
global findDifferentBinaryString
findDifferentBinaryString:
    lea     r8, [rel unique_binary_buffer]
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     rax, qword [rdi + rcx*8]
    mov     dl, byte [rax + rcx]
    xor     dl, 1                   ; '0' <-> '1'
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .loop

.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
