; LeetCode 1979. Find Greatest Common Divisor of Array
; int findGCD(int *nums, int numsSize)
; 先求数组最小值与最大值，再用欧几里得算法求它们的最大公约数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findGCD
findGCD:
    mov     r8d, dword [rdi]        ; min
    mov     r9d, dword [rdi]        ; max
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .gcd
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    jge     .check_max
    mov     r8d, eax
.check_max:
    cmp     eax, r9d
    jle     .next
    mov     r9d, eax
.next:
    inc     ecx
    jmp     .loop

.gcd:
    mov     eax, r8d
    mov     ecx, r9d
.euclid:
    test    ecx, ecx
    jz      .done
    xor     edx, edx
    div     ecx                     ; eax = a / b, edx = a % b
    mov     eax, ecx
    mov     ecx, edx
    jmp     .euclid

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
