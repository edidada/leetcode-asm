; LeetCode 3978. Unique Middle Element
; bool isMiddleElementUnique(int *nums, int numsSize)
; 取中间元素，再数它出现几次，恰为 1 才返回 true。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global isMiddleElementUnique
isMiddleElementUnique:
    mov     eax, esi
    shr     eax, 1
    movsxd  rax, eax
    mov     r8d, [rdi + rax*4]      ; 中间值
    xor     r9d, r9d                ; 计数
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, ecx
    cmp     r8d, [rdi + rax*4]
    jne     .next
    inc     r9d
.next:
    inc     ecx
    jmp     .loop
.done:
    xor     eax, eax
    cmp     r9d, 1
    sete    al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits