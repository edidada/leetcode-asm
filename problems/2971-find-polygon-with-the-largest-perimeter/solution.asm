; LeetCode 2971. Find Polygon With the Largest Perimeter
; long long largestPerimeter(int *nums, int numsSize)
; 升序排序并求总和，从最大边开始向前考虑：若剩余边之和大于当前边，
; 就得到最大周长；否则去掉当前边继续。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global largestPerimeter
largestPerimeter:
    sub     rsp, 8
    call    sort_i32
    add     rsp, 8

    xor     r8, r8                  ; sum = 0
    xor     ecx, ecx
.sum:
    cmp     ecx, esi
    jge     .check
    movsxd  r9, dword [rdi + rcx*4]
    add     r8, r9
    inc     ecx
    jmp     .sum

.check:
    mov     ecx, esi
    dec     ecx
.loop:
    cmp     ecx, 2
    jl      .none
    movsxd  r9, dword [rdi + rcx*4]
    sub     r8, r9                  ; 前 i 条边之和
    cmp     r8, r9
    jg      .found
    dec     ecx
    jmp     .loop

.found:
    lea     rax, [r8 + r9]
    ret

.none:
    mov     rax, -1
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
