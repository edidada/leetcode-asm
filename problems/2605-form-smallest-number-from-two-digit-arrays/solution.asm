; LeetCode 2605. Form Smallest Number From Two Digit Arrays
; int minNumber(int *nums1, int nums1Size, int *nums2, int *nums2Size)
; 若两数组有公共数字，取最小的公共数字；
; 否则分别取各自最小值，用较小者作十位、较大者作个位。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

default rel

section .text
global minNumber
minNumber:
    ; 找最小公共数字
    mov     r8d, 100                ; best common（100 表示不存在）
    xor     r9d, r9d                ; i
.outer:
    cmp     r9d, esi
    jge     .outer_done
    mov     r10d, dword [rdi + r9*4]
    xor     r11d, r11d              ; j
.inner:
    cmp     r11d, ecx
    jge     .outer_next
    cmp     r10d, dword [rdx + r11*4]
    jne     .inner_next
    cmp     r10d, r8d
    jge     .inner_next
    mov     r8d, r10d
.inner_next:
    inc     r11d
    jmp     .inner
.outer_next:
    inc     r9d
    jmp     .outer

.outer_done:
    cmp     r8d, 100
    jge     .no_common
    mov     eax, r8d
    ret

.no_common:
    ; nums1 的最小值
    mov     r8d, 100
    xor     r9d, r9d
.min1_loop:
    cmp     r9d, esi
    jge     .min1_done
    mov     r10d, dword [rdi + r9*4]
    cmp     r10d, r8d
    jge     .min1_next
    mov     r8d, r10d
.min1_next:
    inc     r9d
    jmp     .min1_loop

.min1_done:
    ; nums2 的最小值
    mov     r9d, 100
    xor     r10d, r10d
.min2_loop:
    cmp     r10d, ecx
    jge     .min2_done
    mov     r11d, dword [rdx + r10*4]
    cmp     r11d, r9d
    jge     .min2_next
    mov     r9d, r11d
.min2_next:
    inc     r10d
    jmp     .min2_loop

.min2_done:
    mov     eax, r8d
    cmp     r8d, r9d
    jle     .first_smaller
    imul    eax, r9d, 10            ; nums2 的最小值作十位
    add     eax, r8d
    ret
.first_smaller:
    imul    eax, r8d, 10            ; nums1 的最小值作十位
    add     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
