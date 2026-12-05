; LeetCode 3591. Check if Any Element Has Prime Frequency
; bool checkPrimeFrequency(int *nums, int numsSize)
; 统计每个值的出现次数，只要存在一个出现次数为素数的元素就返回 true。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global checkPrimeFrequency
checkPrimeFrequency:
    sub     rsp, 408                ; int counts[101], 含 1 字节对齐余量
    mov     r8, rdi                 ; nums
    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 101
    rep     stosd

    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .check
    mov     eax, dword [r8 + rcx*4]
    inc     dword [rsp + rax*4]
    inc     ecx
    jmp     .count

.check:
    xor     ecx, ecx
.check_loop:
    cmp     ecx, 101
    jge     .false
    mov     r10d, dword [rsp + rcx*4]
    cmp     r10d, 2
    jl      .next
    mov     r11d, 2                 ; divisor
.trial:
    mov     eax, r11d
    imul    eax, eax
    cmp     eax, r10d
    jg      .prime
    mov     eax, r10d
    xor     edx, edx
    div     r11d
    test    edx, edx
    jz      .next
    inc     r11d
    jmp     .trial

.prime:
    mov     eax, 1
    add     rsp, 408
    ret

.next:
    inc     ecx
    jmp     .check_loop

.false:
    xor     eax, eax
    add     rsp, 408
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
