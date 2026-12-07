; LeetCode 2521. Distinct Prime Factors of Product of Array
; int distinctPrimeFactors(int *nums, int numsSize)
; 乘积的不同质因数就是所有 nums[i] 的质因数的并集。
; 对每个数试除分解，把质因数标记到布尔数组中，最后统计标记个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 1
dpf_seen:
    resb 1002

section .text
global distinctPrimeFactors
distinctPrimeFactors:
    push    rbx
    lea     r8, [rel dpf_seen]
    mov     r9, rdi                 ; nums
    mov     rdi, r8
    mov     ecx, 1002
    xor     eax, eax
    rep     stosb

    xor     ecx, ecx
.num:
    cmp     ecx, esi
    jge     .count
    mov     ebx, dword [r9 + rcx*4] ; x
    mov     r10d, 2
.factor:
    mov     edx, r10d
    imul    edx, r10d
    cmp     edx, ebx
    jg      .remainder
    mov     eax, ebx
    xor     edx, edx
    div     r10d
    test    edx, edx
    jnz     .next_divisor
    mov     ebx, eax
    mov     byte [r8 + r10], 1
    jmp     .factor
.next_divisor:
    inc     r10d
    jmp     .factor
.remainder:
    cmp     ebx, 1
    jle     .next_num
    mov     byte [r8 + rbx], 1
.next_num:
    inc     ecx
    jmp     .num

.count:
    xor     eax, eax
    xor     ecx, ecx
.cnt:
    cmp     ecx, 1001
    jge     .done
    movzx   edx, byte [r8 + rcx]
    add     eax, edx
    inc     ecx
    jmp     .cnt
.done:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
