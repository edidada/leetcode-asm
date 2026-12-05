; LeetCode 917. Reverse Only Letters
; char *reverseOnlyLetters(char *s)
; 双指针只交换英文字母，跳过其他字符。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .text
global reverseOnlyLetters
reverseOnlyLetters:
    mov     rax, rdi
    xor     ecx, ecx
.find_end:
    cmp     byte [rdi + rcx], 0
    je      .setup
    inc     ecx
    jmp     .find_end

.setup:
    dec     ecx
    xor     edx, edx

.loop:
    cmp     edx, ecx
    jge     .done

.skip_left:
    cmp     edx, ecx
    jge     .done
    mov     r8b, byte [rdi + rdx]
    cmp     r8b, 'A'
    jb      .left_skip
    cmp     r8b, 'Z'
    jbe     .left_ok
    cmp     r8b, 'a'
    jb      .left_skip
    cmp     r8b, 'z'
    jbe     .left_ok
.left_skip:
    inc     edx
    jmp     .skip_left

.left_ok:
    mov     r8b, byte [rdi + rdx]
.skip_right:
    cmp     edx, ecx
    jge     .done
    mov     r9b, byte [rdi + rcx]
    cmp     r9b, 'A'
    jb      .right_skip
    cmp     r9b, 'Z'
    jbe     .right_ok
    cmp     r9b, 'a'
    jb      .right_skip
    cmp     r9b, 'z'
    jbe     .right_ok
.right_skip:
    dec     ecx
    jmp     .skip_right

.right_ok:
    mov     byte [rdi + rdx], r9b
    mov     byte [rdi + rcx], r8b
    inc     edx
    dec     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
