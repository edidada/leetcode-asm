; LeetCode 3101. Count Alternating Subarrays
; long long countAlternatingSubarrays(int *nums, int numsSize)
; 相邻元素不相等时可以延长当前交替段，每个位置贡献当前段长个新子数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global countAlternatingSubarrays
countAlternatingSubarrays:
    xor     eax, eax                ; 答案
    xor     ecx, ecx                ; 下标
    xor     edx, edx                ; 当前交替段长度
.loop:
    cmp     ecx, esi
    jge     .done
    test    ecx, ecx
    jz      .new_run
    mov     r8d, dword [rdi + rcx*4]
    mov     r9d, dword [rdi + rcx*4 - 4]
    cmp     r8d, r9d
    jne     .extend
.new_run:
    mov     edx, 1
    jmp     .add
.extend:
    inc     edx
.add:
    add     rax, rdx
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
