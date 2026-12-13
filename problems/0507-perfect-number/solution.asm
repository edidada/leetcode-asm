; LeetCode 507. Perfect Number
; bool checkPerfectNumber(int num)
;
; 枚举到 sqrt(num) 成对累加真因子，最后与 num 比较。

default rel

section .text

global checkPerfectNumber
checkPerfectNumber:
    cmp     edi, 1
    jle     .no
    mov     r8d, edi
    mov     r10d, 1
    mov     ecx, 2
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, r8d
    jg      .done
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next
    add     r10d, ecx
    cmp     eax, ecx
    je      .next
    add     r10d, eax
.next:
    inc     ecx
    jmp     .loop
.done:
    xor     eax, eax
    cmp     r10d, r8d
    jne     .ret
    mov     eax, 1
.ret:
    ret
.no:
    xor     eax, eax
    ret
