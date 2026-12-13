; LeetCode 672. Bulb Switcher II
default rel
section .text
global flipLights

; int flipLights(int n, int presses)
; 四种操作独立可交换，只需看 presses 的奇偶与 n 的规模，状态数有限，直接分类返回。
flipLights:
    test esi, esi
    jz .ret1
    cmp edi, 1
    jne .c2
    mov eax, 2
    ret
.c2:
    cmp edi, 2
    jne .c3
    cmp esi, 1
    jne .ret4
    mov eax, 3
    ret
.c3:
    cmp esi, 1
    jne .c3b
    mov eax, 4
    ret
.c3b:
    cmp esi, 2
    jne .ret8
    mov eax, 7
    ret
.ret1:
    mov eax, 1
    ret
.ret4:
    mov eax, 4
    ret
.ret8:
    mov eax, 8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits