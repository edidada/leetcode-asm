; LeetCode 2455. Average Value of Even Numbers That Are Divisible by Three
; int averageValue(int *nums, int numsSize)
; 累加所有既是偶数又能被 3 整除的元素，最后返回整数平均值；
; 若没有满足条件的元素则返回 0。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global averageValue
averageValue:
    mov     r11d, 3                 ; 除数常量
    xor     r8d, r8d                ; 总和
    xor     r9d, r9d                ; 个数
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r10d, dword [rdi + rcx*4]
    test    r10b, 1                 ; 偶数
    jnz     .next
    mov     eax, r10d
    xor     edx, edx
    div     r11d
    test    edx, edx                ; 能被 3 整除
    jnz     .next
    add     r8d, r10d
    inc     r9d
.next:
    inc     ecx
    jmp     .loop

.done:
    test    r9d, r9d
    jz      .zero
    mov     eax, r8d
    xor     edx, edx
    div     r9d                     ; 整数平均值
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
