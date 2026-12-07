; LeetCode 3012. Minimize Length of Array Using Operations
; int minimumArrayLength(int *nums, int numsSize)
; 设最小值为 mi。若存在元素不是 mi 的倍数，可以造出比 mi 更小的正数，
; 最终消到只剩一个元素；否则所有元素都是 mi 的倍数，统计 mi 的个数，
; 两两配对后剩下 ceil(cnt / 2) 个。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimumArrayLength
minimumArrayLength:
    mov     r8d, dword [rdi]        ; mi
    mov     ecx, 1
.min_loop:
    cmp     ecx, esi
    jge     .min_done
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    jge     .min_next
    mov     r8d, eax
.min_next:
    inc     ecx
    jmp     .min_loop
.min_done:
    xor     r9d, r9d                ; mi 的个数
    xor     ecx, ecx
.check_loop:
    cmp     ecx, esi
    jge     .check_done
    mov     r10d, dword [rdi + rcx*4]
    mov     eax, r10d
    xor     edx, edx
    div     r8d
    test    edx, edx
    jnz     .one
    cmp     r10d, r8d
    jne     .not_equal
    inc     r9d
.not_equal:
    inc     ecx
    jmp     .check_loop
.one:
    mov     eax, 1
    ret
.check_done:
    lea     eax, [r9d + 1]
    shr     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
