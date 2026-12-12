; LeetCode 991. Broken Calculator
; int brokenCalc(int startValue, int target)
;
; 逆向贪心：target 为偶数就除以 2，为奇数就加 1，直到不大于 startValue。

section .text
global brokenCalc
brokenCalc:
    mov     eax, edi
    mov     ecx, esi
    xor     r8d, r8d
.loop:
    cmp     ecx, eax
    jle     .done
    test    ecx, 1
    jz      .even
    inc     ecx
    jmp     .cnt
.even:
    sar     ecx, 1
.cnt:
    inc     r8d
    jmp     .loop
.done:
    sub     eax, ecx
    add     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits