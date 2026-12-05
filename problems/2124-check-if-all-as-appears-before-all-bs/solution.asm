; LeetCode 2124. Check if All A's Appears Before All B's
; bool checkString(char *s)
; 扫描字符串，一旦遇到过 'b'，之后再出现 'a' 就不合法。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global checkString
checkString:
    xor     ecx, ecx                ; 下标
    xor     edx, edx                ; 是否已经出现 'b'

.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .true
    cmp     al, 'b'
    jne     .check_a
    mov     edx, 1
    jmp     .next
.check_a:
    cmp     al, 'a'
    jne     .next
    test    edx, edx
    jnz     .false                  ; 'b' 之后又出现 'a'
.next:
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
