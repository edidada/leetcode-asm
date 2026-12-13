; LeetCode 507. Perfect Number
; bool checkPerfectNumber(int num)

default rel

section .text

global checkPerfectNumber
checkPerfectNumber:
    cmp     edi, 1
    jle     .no
    mov     esi, 1                   ; sum
    mov     ecx, 2
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, edi
    jg      .end
    mov     eax, edi
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next
    add     esi, ecx
    cmp     eax, ecx
    je      .next
    add     esi, eax
.next:
    inc     ecx
    jmp     .loop
.end:
    xor     eax, eax
    cmp     esi, edi
    sete    al
    movzx   eax, al
    ret
.no:
    xor     eax, eax
    ret