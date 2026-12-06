; LeetCode 2012. Sum of Beauty in the Array
; int sumOfBeauties(int *nums, int numsSize)
; 预处理前缀最大值和后缀最小值，再按题面规则累加每个位置的 beauty。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
beauty_prefix_max:
    resd 100000
beauty_suffix_min:
    resd 100000

section .text
global sumOfBeauties
sumOfBeauties:
    movsxd  rsi, esi
    cmp     esi, 3
    jl      .zero

    lea     r8, [rel beauty_prefix_max]
    lea     r9, [rel beauty_suffix_min]

    ; prefix_max[i] = max(nums[0..i-1])
    mov     eax, dword [rdi]
    mov     ecx, 1
.prefix:
    cmp     ecx, esi
    jge     .prefix_done
    mov     dword [r8 + rcx*4], eax
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, eax
    jle     .prefix_next
    mov     eax, edx
.prefix_next:
    inc     ecx
    jmp     .prefix
.prefix_done:

    ; suffix_min[i] = min(nums[i+1..n-1])
    mov     eax, dword [rdi + rsi*4 - 4]
    mov     ecx, esi
    sub     ecx, 2
.suffix:
    test    ecx, ecx
    js      .suffix_done
    mov     dword [r9 + rcx*4], eax
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, eax
    jge     .suffix_next
    mov     eax, edx
.suffix_next:
    dec     ecx
    jmp     .suffix
.suffix_done:

    xor     r10d, r10d              ; sum
    mov     ecx, 1
.scan:
    lea     edx, [rsi - 1]
    cmp     ecx, edx
    jge     .done
    mov     eax, dword [rdi + rcx*4]

    ; beauty 2：大于左侧所有元素，且小于右侧所有元素
    cmp     eax, dword [r8 + rcx*4]
    jle     .local_check
    cmp     eax, dword [r9 + rcx*4]
    jge     .local_check
    add     r10d, 2
    jmp     .scan_next

    ; beauty 1：仅满足局部严格递增
.local_check:
    mov     edx, dword [rdi + rcx*4 - 4]
    cmp     edx, eax
    jge     .scan_next
    mov     edx, dword [rdi + rcx*4 + 4]
    cmp     eax, edx
    jge     .scan_next
    inc     r10d

.scan_next:
    inc     ecx
    jmp     .scan
.done:
    mov     eax, r10d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
