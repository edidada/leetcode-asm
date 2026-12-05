; LeetCode 1295. Find Numbers with Even Number of Digits
; int findNumbers(int *nums, int numsSize)
; 对每个数用除以 10 的方式统计位数，位数为偶数则答案加一。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findNumbers
findNumbers:
    xor     r8d, r8d                ; 结果
    xor     ecx, ecx                ; 下标
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    xor     r11d, r11d              ; 位数
.digits:
    inc     r11d
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    test    eax, eax
    jnz     .digits
    test    r11d, 1
    jnz     .next
    inc     r8d
.next:
    inc     ecx
    jmp     .outer
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
