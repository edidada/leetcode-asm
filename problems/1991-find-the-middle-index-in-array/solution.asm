; LeetCode 1991. Find the Middle Index in Array
; int findMiddleIndex(int *nums, int numsSize)
; 先求总和，再从左向右扫描，维护左侧和，判断左右两侧和是否相等。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findMiddleIndex
findMiddleIndex:
    xor     r8d, r8d                ; 总和
    xor     ecx, ecx
.sum:
    cmp     ecx, esi
    jge     .scan
    add     r8d, dword [rdi + rcx*4]
    inc     ecx
    jmp     .sum

.scan:
    xor     ecx, ecx                ; 下标
    xor     r9d, r9d                ; 左侧和
.loop:
    cmp     ecx, esi
    jge     .none
    mov     eax, dword [rdi + rcx*4]
    mov     edx, r8d
    sub     edx, r9d
    sub     edx, eax                ; 右侧和
    cmp     edx, r9d
    je      .found
    add     r9d, eax
    inc     ecx
    jmp     .loop

.found:
    mov     eax, ecx
    ret
.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
