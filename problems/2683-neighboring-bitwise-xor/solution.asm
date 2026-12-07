; LeetCode 2683. Neighboring Bitwise XOR
; bool doesValidArrayExist(int *derived, int derivedSize)
; 合法数组存在当且仅当所有 derived 元素的异或和为 0。
;
; System V AMD64 ABI: rdi = derived, esi = derivedSize, 返回值 al

default rel

section .text
global doesValidArrayExist
doesValidArrayExist:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    xor     eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop
.done:
    test    eax, eax
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
