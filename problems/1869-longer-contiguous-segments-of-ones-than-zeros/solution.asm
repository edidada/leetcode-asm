; LeetCode 1869. Longer Contiguous Segments of Ones than Zeros
; bool checkZeroOnes(char *s)
; 分别统计最长的连续 1 段和最长的连续 0 段，比较两者长度。
;
; System V AMD64 ABI: rdi = s, 返回值 eax = 0/1

default rel

section .text
global checkZeroOnes
checkZeroOnes:
    xor     r8d, r8d                ; 最长连续 1
    xor     r9d, r9d                ; 最长连续 0
    xor     ecx, ecx                ; 当前连续 1
    xor     edx, edx                ; 当前连续 0

.loop:
    mov     al, byte [rdi]
    test    al, al
    jz      .finish
    cmp     al, '1'
    jne     .is_zero

    inc     ecx
    xor     edx, edx
    cmp     ecx, r8d
    jle     .next
    mov     r8d, ecx
    jmp     .next

.is_zero:
    inc     edx
    xor     ecx, ecx
    cmp     edx, r9d
    jle     .next
    mov     r9d, edx

.next:
    inc     rdi
    jmp     .loop

.finish:
    cmp     r8d, r9d
    setg    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
