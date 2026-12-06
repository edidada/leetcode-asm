; LeetCode 1780. Check if Number is a Sum of Powers of Three
; bool checkPowersOfThree(int n)
; 三进制表示的每一位只能是 0 或 1；若出现数字 2，则无法表示成互不相同的 3 的幂之和。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global checkPowersOfThree
checkPowersOfThree:
    mov     eax, edi
.loop:
    test    eax, eax
    jz      .true
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    cmp     edx, 2
    je      .false
    jmp     .loop
.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
