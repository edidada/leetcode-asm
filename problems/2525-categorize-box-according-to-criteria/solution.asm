; LeetCode 2525. Categorize Box According to Criteria
; char *categorizeBox(int length, int width, int height, int mass)
; 任一维 >= 10^4 或体积 >= 10^9 为 Bulky；mass >= 100 为 Heavy。
;
; System V AMD64 ABI: edi = length, esi = width, edx = height, ecx = mass
; 返回值 rax 指向只读字符串

default rel

section .rodata
box_bulky:   db "Bulky", 0
box_heavy:   db "Heavy", 0
box_both:    db "Both", 0
box_neither: db "Neither", 0

section .text
global categorizeBox
categorizeBox:
    xor     r8d, r8d                ; bulky = 0
    cmp     edi, 10000
    jge     .bulky
    cmp     esi, 10000
    jge     .bulky
    cmp     edx, 10000
    jge     .bulky
    ; 各维都小于 10^4 时体积必小于 10^12，64 位乘法不会溢出
    mov     eax, edi
    mov     r9d, esi
    imul    rax, r9
    mov     r10d, edx
    imul    rax, r10
    cmp     rax, 1000000000
    jl      .not_bulky
.bulky:
    mov     r8d, 1
.not_bulky:
    xor     r9d, r9d                ; heavy = 0
    cmp     ecx, 100
    jl      .not_heavy
    mov     r9d, 1
.not_heavy:
    test    r8d, r8d
    jz      .check_heavy
    test    r9d, r9d
    jz      .only_bulky
    lea     rax, [rel box_both]
    ret
.only_bulky:
    lea     rax, [rel box_bulky]
    ret

.check_heavy:
    test    r9d, r9d
    jz      .neither
    lea     rax, [rel box_heavy]
    ret
.neither:
    lea     rax, [rel box_neither]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
