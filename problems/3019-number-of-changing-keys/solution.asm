; LeetCode 3019. Number of Changing Keys
; int countKeyChanges(char *s)
; 比较相邻字符，忽略大小写差异，统计不同的次数。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countKeyChanges
countKeyChanges:
    xor     eax, eax                ; changes
    movzx   ecx, byte [rdi]         ; previous char
    test    cl, cl
    jz      .done
    ; 转小写
    cmp     cl, 'A'
    jb      .start
    cmp     cl, 'Z'
    ja      .start
    add     cl, 32
.start:
    inc     rdi

.loop:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .done
    ; 转小写
    cmp     dl, 'A'
    jb      .compare
    cmp     dl, 'Z'
    ja      .compare
    add     dl, 32
.compare:
    cmp     dl, cl
    je      .same
    inc     eax
.same:
    mov     ecx, edx
    inc     rdi
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
