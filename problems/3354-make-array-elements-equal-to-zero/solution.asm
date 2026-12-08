; LeetCode 3354. Make Array Elements Equal to Zero
; int countValidSelections(int *nums, int numsSize)
; 对每个 nums[i] == 0 的位置，设左侧和为 L、右侧和为 R。
; 若 L == R，则左右两个方向都可行（2 种）；若 |L-R| == 1，则恰有一个方向可行。
; 扫描一遍前缀和即可统计。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countValidSelections
countValidSelections:
    xor     eax, eax                ; total
    xor     ecx, ecx
.sum:
    cmp     ecx, esi
    jge     .sum_done
    add     eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .sum
.sum_done:
    xor     ecx, ecx                ; left
    xor     r8d, r8d                ; answer
    xor     edx, edx                ; i
.loop:
    cmp     edx, esi
    jge     .done
    mov     r9d, dword [rdi + rdx*4]
    mov     r10d, eax
    sub     r10d, ecx
    sub     r10d, r9d               ; right = total - left - nums[i]
    test    r9d, r9d
    jnz     .next
    cmp     ecx, r10d
    jne     .not_equal
    add     r8d, 2
    jmp     .next
.not_equal:
    mov     r11d, ecx
    sub     r11d, r10d
    jns     .abs_ok
    neg     r11d
.abs_ok:
    cmp     r11d, 1
    jne     .next
    inc     r8d
.next:
    add     ecx, r9d
    inc     edx
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
