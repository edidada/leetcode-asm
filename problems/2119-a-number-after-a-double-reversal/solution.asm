; LeetCode 2119. A Number After a Double Reversal
; bool isSameAfterReversals(int num)
; 反转两次能否还原，只取决于数字末尾是否为 0（0 本身除外）。
; 若末尾是 0，第一次反转会丢掉这些 0，第二次无法补回。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global isSameAfterReversals
isSameAfterReversals:
    test    edi, edi
    jz      .same                   ; 0 反转后仍然是 0
    mov     eax, edi
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; edx = num % 10
    test    edx, edx
    jz      .different              ; 末尾是 0，无法还原
.same:
    mov     eax, 1
    ret
.different:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
