; LeetCode 3162. Find the Number of Good Pairs I
; int numberOfPairs(int *nums1, int nums1Size, int *nums2, int nums2Size, int k)
; 枚举所有 (i, j)，统计满足 nums1[i] % (nums2[j] * k) == 0 的对数。
;
; System V AMD64 ABI:
;   rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size, r8d = k

default rel

section .text
global numberOfPairs
numberOfPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdx                    ; nums2
    mov     r13d, esi                   ; nums1Size
    mov     ebx, ecx                    ; nums2Size
    mov     r14d, r8d                   ; k
    xor     r15d, r15d                  ; pair count
    xor     r9d, r9d                    ; i = 0

.outer:
    cmp     r9d, r13d
    jge     .done
    mov     r11d, dword [rdi + r9*4]    ; nums1[i]
    xor     r10d, r10d                  ; j = 0

.inner:
    cmp     r10d, ebx
    jge     .next_i
    mov     eax, dword [r12 + r10*4]
    imul    eax, r14d                   ; nums2[j] * k
    mov     r8d, eax                    ; divisor
    mov     eax, r11d
    xor     edx, edx
    div     r8d
    test    edx, edx
    jne     .skip
    inc     r15d
.skip:
    inc     r10d
    jmp     .inner

.next_i:
    inc     r9d
    jmp     .outer

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
