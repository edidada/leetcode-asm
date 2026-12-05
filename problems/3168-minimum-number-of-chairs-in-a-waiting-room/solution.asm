; LeetCode 3168. Minimum Number of Chairs in a Waiting Room
; int minimumChairs(char *s)
; 'E' 使当前人数加一，'L' 使其减一，答案是过程中的最大人数。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minimumChairs
minimumChairs:
    xor     eax, eax                    ; current occupants
    xor     edx, edx                    ; maximum
    xor     ecx, ecx

.loop:
    movzx   r8d, byte [rdi + rcx]
    test    r8d, r8d
    je      .done
    cmp     r8d, 'E'
    jne     .leave
    inc     eax
    cmp     eax, edx
    jle     .next
    mov     edx, eax                    ; maximum = max(maximum, current)
    jmp     .next

.leave:
    dec     eax

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
