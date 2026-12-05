; LeetCode 2656. Maximum Sum With Exactly K Elements
; int maximizeSum(int *nums, int numsSize, int k)
; 每次选当前最大值并把它加一，最大和 = max * k + k*(k-1)/2。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global maximizeSum
maximizeSum:
    mov     r8d, dword [rdi]        ; 最大值
    mov     ecx, 1
.find_max:
    cmp     ecx, esi
    jge     .found
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    jle     .next
    mov     r8d, eax
.next:
    inc     ecx
    jmp     .find_max

.found:
    imul    r8d, edx                ; max * k
    mov     eax, edx
    dec     eax
    imul    eax, edx                ; k * (k - 1)
    sar     eax, 1                  ; / 2
    add     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
