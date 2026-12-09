; LeetCode 3818. Minimum Prefix Removal to Make Array Strictly Increasing
; int minimumPrefixLength(int *nums, int numsSize)
; 从右往左找最长的「严格递增后缀」，其起点就是需要删掉的前缀长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minimumPrefixLength
minimumPrefixLength:
    mov     ecx, esi                ; n
    dec     ecx                     ; 后缀起点
.loop:
    test    ecx, ecx
    jle     .fin
    movsxd  rax, ecx
    movsxd  r8, dword [rdi + rax*4]       ; nums[i]
    movsxd  r9, dword [rdi + rax*4 - 4]   ; nums[i-1]
    cmp     r9, r8
    jge     .fin
    dec     ecx
    jmp     .loop
.fin:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits