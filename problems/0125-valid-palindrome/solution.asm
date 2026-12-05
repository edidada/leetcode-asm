; LeetCode 125. Valid Palindrome
; bool isPalindromeString(char *s)
; 双指针跳过非字母数字字符，并把大写转成小写后比较。
; 名称加 String 后缀是为了与第 9 题的 C 符号区分。
;
; System V AMD64 ABI: rdi = s, 返回值 al

default rel

section .text
global isPalindromeString
isPalindromeString:
    xor     ecx, ecx                ; left = 0
    xor     edx, edx                ; right = strlen(s)

.find_end:
    cmp     byte [rdi + rdx], 0
    je      .scan
    inc     edx
    jmp     .find_end

.scan:
    dec     edx                     ; right = len - 1

.loop:
    cmp     ecx, edx
    jge     .true

.skip_left:
    cmp     ecx, edx
    jg      .true
    mov     al, byte [rdi + rcx]
    cmp     al, '0'
    jb      .left_upper
    cmp     al, '9'
    jbe     .left_ok

.left_upper:
    cmp     al, 'A'
    jb      .left_lower
    cmp     al, 'Z'
    jbe     .left_to_lower

.left_lower:
    cmp     al, 'a'
    jb      .left_skip
    cmp     al, 'z'
    jbe     .left_ok

.left_skip:
    inc     ecx
    jmp     .skip_left

.left_to_lower:
    add     al, 32
    jmp     .left_ok

.left_ok:
    mov     r8b, byte [rdi + rdx]

.right_upper:
    cmp     r8b, '0'
    jb      .right_upper_check
    cmp     r8b, '9'
    jbe     .right_ok

.right_upper_check:
    cmp     r8b, 'A'
    jb      .right_lower
    cmp     r8b, 'Z'
    jbe     .right_to_lower

.right_lower:
    cmp     r8b, 'a'
    jb      .right_skip
    cmp     r8b, 'z'
    jbe     .right_ok

.right_skip:
    dec     edx
    jmp     .skip_left

.right_to_lower:
    add     r8b, 32
    jmp     .right_ok

.right_ok:
    cmp     al, r8b
    jne     .false
    inc     ecx
    dec     edx
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
