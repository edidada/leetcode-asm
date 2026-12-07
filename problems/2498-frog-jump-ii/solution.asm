; LeetCode 2498. Frog Jump II
; int maxJump(int *stones, int stonesSize)
; 最优策略是隔一个石头跳一次。答案为第一段的长度与所有
; stones[i] - stones[i - 2]（i >= 2）中的最大值。
;
; System V AMD64 ABI: rdi = stones, esi = stonesSize, 返回值 eax

default rel

section .text
global maxJump
maxJump:
    mov     eax, dword [rdi + 4]
    sub     eax, dword [rdi]        ; stones[1] - stones[0]
    mov     ecx, 2
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    sub     edx, dword [rdi + rcx*4 - 8]
    cmp     edx, eax
    jle     .next
    mov     eax, edx
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
