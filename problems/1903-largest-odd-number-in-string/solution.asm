; LeetCode 1903. Largest Odd Number in String
; char *largestOddNumber(char *num)
; 找到最靠右的奇数字符，截断其后的所有字符；没有奇数位时返回空字符串。
;
; System V AMD64 ABI: rdi = num, 返回值 rax = num

default rel

section .text
global largestOddNumber
largestOddNumber:
    mov     rax, rdi                ; 返回值
    mov     r8, -1                  ; 最后一个奇数位的下标
    xor     ecx, ecx

.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    test    dl, 1                   ; '1'..'9' 中奇数 ASCII 码也是奇数
    jz      .next
    mov     r8, rcx

.next:
    inc     ecx
    jmp     .loop

.done:
    test    r8, r8
    js      .empty
    mov     byte [rdi + r8 + 1], 0  ; 截断到最后一个奇数位
    ret

.empty:
    mov     byte [rdi], 0
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
