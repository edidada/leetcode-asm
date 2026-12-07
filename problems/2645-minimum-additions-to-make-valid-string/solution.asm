; LeetCode 2645. Minimum Additions to Make Valid String
; int addMinimum(char *word)
; 把 word 看作 "abc" 无限循环的子序列：
;   - 第一个字符前补 word[0]-'a' 个字符；
;   - 相邻字符若跨过 d 个位置，补 (d+2)%3 个；
;   - 最后补 'c'-word[last] 个字符。
;
; System V AMD64 ABI: rdi = word，返回值 eax

default rel

section .text
global addMinimum
addMinimum:
    xor     eax, eax
    movzx   ecx, byte [rdi]
    test    cl, cl
    jz      .done

    sub     ecx, 'a'
    add     eax, ecx                ; 首字符之前
    mov     edx, ecx                ; prev

.next:
    inc     rdi
    movzx   ecx, byte [rdi]
    test    cl, cl
    jz      .tail
    sub     ecx, 'a'                ; cur

    mov     r8d, ecx
    sub     r8d, edx                ; cur - prev
    add     r8d, 2
    cmp     r8d, 3
    jl      .mod_done
    sub     r8d, 3
.mod_done:
    add     eax, r8d
    mov     edx, ecx
    jmp     .next

.tail:
    sub     eax, edx
    add     eax, 2                  ; 'c' - prev
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
