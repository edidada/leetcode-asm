; LeetCode 2496. Maximum Value of a String in an Array
; int maximumValue(char **strs, int strsSize)
; 对每个字符串：若全部由数字组成，则取它的数值；否则取它的长度。
; 返回所有值中的最大值。
;
; System V AMD64 ABI: rdi = strs, esi = strsSize, 返回值 eax

default rel

section .text
global maximumValue
maximumValue:
    xor     r8d, r8d                ; 最大值
    xor     r9d, r9d                ; 字符串下标
.outer:
    cmp     r9d, esi
    jge     .done
    mov     r10, [rdi + r9*8]
    xor     r11d, r11d              ; 长度
.len:
    cmp     byte [r10 + r11], 0
    je      .have_len
    inc     r11d
    jmp     .len
.have_len:
    xor     ecx, ecx                ; 数字检查下标
.num_check:
    cmp     ecx, r11d
    jge     .is_number
    movzx   eax, byte [r10 + rcx]
    sub     eax, '0'
    cmp     eax, 9
    ja      .not_number
    inc     ecx
    jmp     .num_check
.is_number:
    xor     edx, edx                ; 解析数值
    xor     ecx, ecx
.parse:
    cmp     ecx, r11d
    jge     .have_value
    imul    edx, edx, 10
    movzx   eax, byte [r10 + rcx]
    sub     eax, '0'
    add     edx, eax
    inc     ecx
    jmp     .parse
.not_number:
    mov     edx, r11d               ; 非纯数字，取长度
.have_value:
    cmp     edx, r8d
    jle     .next
    mov     r8d, edx
.next:
    inc     r9d
    jmp     .outer
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
