; LeetCode 3895. Count Digit Appearances
; int countDigitOccurrences(int *nums, int numsSize, int digit)
; 对每个元素反复 (商, 余数) 拆分，余数等于 digit 就 +1；0 本身单独计一次。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = digit
; 寄存器：r11d = digit，r15d = 答案，r8d = 商，r9d = 余数

default rel

section .text
global countDigitOccurrences
countDigitOccurrences:
    push    r15
    mov     r11d, edx               ; 目标数字
    xor     r15d, r15d              ; 答案
    xor     ecx, ecx
.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8d, [rdi + rcx*4]      ; 商
    test    r8d, r8d
    jnz     .split
    test    r11d, r11d
    jnz     .next
    inc     r15d
    jmp     .next
.split:
    mov     r10d, 10
.dloop:
    mov     eax, r8d
    xor     edx, edx
    div     r10d
    mov     r8d, eax                ; 新商
    mov     r9d, edx               ; 余数
    cmp     r9d, r11d
    jne     .nocount
    inc     r15d
.nocount:
    test    r8d, r8d
    jnz     .dloop
.next:
    inc     ecx
    jmp     .outer
.done:
    mov     eax, r15d
    pop     r15
    ret

section .note.GNU-stack noalloc noexec nowrite progbits