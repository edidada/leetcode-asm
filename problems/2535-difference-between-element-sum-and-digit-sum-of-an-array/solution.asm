; LeetCode 2535. Difference Between Element Sum and Digit Sum of an Array
; int differenceOfSum(int *nums, int numsSize)
; 分别求出元素和与各位数字和，返回两者之差的绝对值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global differenceOfSum
differenceOfSum:
    xor     r8d, r8d                ; 元素和
    xor     r9d, r9d                ; 数字和
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r10d, dword [rdi + rcx*4]
    add     r8d, r10d

    ; 取绝对值后逐位累加
    mov     edx, r10d
    test    edx, edx
    jns     .abs_ok
    neg     edx
.abs_ok:
    test    edx, edx
    jz      .next
    mov     r11d, 10
.digit_loop:
    test    edx, edx
    jz      .next
    mov     eax, edx
    xor     edx, edx
    div     r11d
    add     r9d, edx
    mov     edx, eax
    jmp     .digit_loop

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r8d
    sub     eax, r9d
    jns     .ret
    neg     eax
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
