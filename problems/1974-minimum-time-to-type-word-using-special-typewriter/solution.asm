; LeetCode 1974. Minimum Time to Type Word Using Special Typewriter
; int minTimeToType(char *word)
; 指针从 'a' 出发，每输入一个字母花费 1 秒，另加指针移动的环形最短距离。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .text
global minTimeToType
minTimeToType:
    xor     r8d, r8d                ; 总时间
    mov     ecx, 'a'                ; 当前指针字符

.loop:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .done

    mov     edx, eax
    sub     edx, ecx                ; 有符号差值
    mov     r9d, edx
    sar     r9d, 31
    xor     edx, r9d
    sub     edx, r9d                ; edx = abs(diff)
    cmp     edx, 13
    jle     .move
    mov     r9d, 26
    sub     r9d, edx                ; 反向绕行更短
    mov     edx, r9d

.move:
    add     r8d, edx                ; 移动时间
    inc     r8d                     ; 输入时间
    mov     ecx, eax                ; 更新指针
    inc     rdi
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
