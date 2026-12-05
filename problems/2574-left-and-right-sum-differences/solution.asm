; LeetCode 2574. Left and Right Sum Differences
; int *leftRightDifference(int *nums, int numsSize, int *returnSize)
; 先求总和，再遍历维护左侧和，右侧和 = 总和 - 左侧和 - 当前元素，
; 结果为 |左侧和 - 右侧和|。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
; 返回值 rax 指向静态结果数组

default rel

section .bss
align 4
lrd_result:
    resd 1000

section .text
global leftRightDifference
leftRightDifference:
    mov     dword [rdx], esi
    lea     r8, [rel lrd_result]

    xor     r9d, r9d                ; 总和
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, esi
    jge     .build
    add     r9d, dword [rdi + rcx*4]
    inc     ecx
    jmp     .sum_loop

.build:
    xor     ecx, ecx                ; 下标
    xor     r10d, r10d              ; 左侧和
.build_loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, r9d
    sub     eax, r10d
    sub     eax, dword [rdi + rcx*4] ; 右侧和
    mov     r11d, eax
    sub     r11d, r10d               ; 右侧和 - 左侧和
    test    r11d, r11d
    jns     .store
    neg     r11d
.store:
    mov     dword [r8 + rcx*4], r11d
    add     r10d, dword [rdi + rcx*4]
    inc     ecx
    jmp     .build_loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
