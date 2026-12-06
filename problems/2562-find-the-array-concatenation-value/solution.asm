; LeetCode 2562. Find the Array Concatenation Value
; long long findTheArrayConcVal(int *nums, int numsSize)
; 双指针从两端取数，把两个数的十进制表示拼接后累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global findTheArrayConcVal
findTheArrayConcVal:
    xor     r8, r8                  ; result
    xor     r9d, r9d                ; left index
    lea     r10d, [rsi - 1]         ; right index

.loop:
    cmp     r9d, r10d
    jge     .middle
    mov     r11, 10                 ; 10 ^ (digits of right value)
    mov     ecx, dword [rdi + r10*4]
.digits:
    cmp     ecx, 10
    jb      .digits_done
    mov     eax, ecx
    xor     edx, edx
    mov     esi, 10
    div     esi
    mov     ecx, eax
    imul    r11, 10
    jmp     .digits

.digits_done:
    mov     eax, dword [rdi + r9*4]
    imul    rax, r11
    mov     ecx, dword [rdi + r10*4]
    add     rax, rcx
    add     r8, rax
    inc     r9d
    dec     r10d
    jmp     .loop

.middle:
    jne     .done                   ; left > right
    mov     eax, dword [rdi + r9*4]
    add     r8, rax

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
