; LeetCode 1486. XOR Operation in an Array
; int xorOperation(int n, int start)
; 构造 nums[i] = start + 2 * i，把所有元素异或起来。
;
; System V AMD64 ABI: edi = n, esi = start, 返回值 eax

default rel

section .text
global xorOperation
xorOperation:
    xor     eax, eax                ; result
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, edi
    jge     .done
    lea     edx, [rsi + rcx*2]      ; start + 2 * i
    xor     eax, edx
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
