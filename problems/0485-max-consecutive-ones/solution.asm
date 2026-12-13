; LeetCode 485. Max Consecutive Ones
; int findMaxConsecutiveOnes(int *nums, int numsSize)

default rel

section .text

global findMaxConsecutiveOnes
findMaxConsecutiveOnes:
    xor     eax, eax
    xor     edx, edx
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  r8, ecx
    cmp     dword [rdi + r8*4], 1
    jne     .reset
    inc     edx
    cmp     edx, eax
    jle     .next
    mov     eax, edx
    jmp     .next
.reset:
    xor     edx, edx
.next:
    inc     ecx
    jmp     .loop
.done:
    ret