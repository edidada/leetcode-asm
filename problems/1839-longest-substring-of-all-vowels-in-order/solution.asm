; LeetCode 1839. Longest Substring Of All Vowels in Order
; int longestBeautifulSubstring(char *word)
; 扫描字符组：组内字符必须非递减，且只有以 'a' 开头并能延伸到 'u' 的组才合法。
;
; System V AMD64 ABI: rdi = word

default rel

section .text
global longestBeautifulSubstring
longestBeautifulSubstring:
    xor     r8d, r8d                ; i
    xor     r9d, r9d                ; best
.loop:
    mov     al, [rdi + r8]
    test    al, al
    jz      .done
    cmp     al, 'a'
    je      .start
    inc     r8d
    jmp     .loop

.start:
    mov     ecx, r8d                ; j
    mov     r10d, 1                 ; 组内不同字符数，起点是 'a'
.grow:
    mov     al, [rdi + rcx + 1]
    test    al, al
    jz      .group_end
    mov     dl, [rdi + rcx]
    cmp     al, dl
    jb      .group_end              ; 字符递减，组结束
    je      .same_char
    inc     r10d                    ; 进入新的（更大的）字符
.same_char:
    inc     ecx
    jmp     .grow

.group_end:
    mov     al, [rdi + rcx]
    cmp     al, 'u'
    jne     .advance
    cmp     r10d, 5                 ; 必须集齐 a,e,i,o,u
    jne     .advance
    mov     eax, ecx
    sub     eax, r8d
    inc     eax
    cmp     eax, r9d
    jle     .advance
    mov     r9d, eax

.advance:
    lea     r8d, [rcx + 1]
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
