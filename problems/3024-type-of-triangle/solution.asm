; LeetCode 3024. Type of Triangle
; char *triangleType(int *nums, int numsSize)
; 升序排序三条边，先判断能否构成三角形，再按相等关系判断类型。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .rodata
none_str:        db "none", 0
equilateral_str: db "equilateral", 0
isosceles_str:   db "isosceles", 0
scalene_str:     db "scalene", 0

section .text
global triangleType
triangleType:
    sub     rsp, 8
    call    sort_i32
    add     rsp, 8

    mov     eax, dword [rdi]
    mov     ecx, dword [rdi + 4]
    mov     edx, dword [rdi + 8]

    mov     r8d, eax
    add     r8d, ecx
    cmp     r8d, edx
    jle     .none

    cmp     eax, ecx
    jne     .check_ac
    cmp     ecx, edx
    je      .equilateral
    jmp     .isosceles

.check_ac:
    cmp     eax, edx
    je      .isosceles
    cmp     ecx, edx
    je      .isosceles
    jmp     .scalene

.equilateral:
    lea     rax, [rel equilateral_str]
    ret
.isosceles:
    lea     rax, [rel isosceles_str]
    ret
.scalene:
    lea     rax, [rel scalene_str]
    ret
.none:
    lea     rax, [rel none_str]
    ret

; 插入排序：rdi = 数组, esi = 长度，按升序原地排序
sort_i32:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx*4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx*4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    lea     r9d, [rdx + 1]
    mov     dword [rdi + r9*4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
