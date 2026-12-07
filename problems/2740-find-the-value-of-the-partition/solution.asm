; LeetCode 2740. Find the Value of the Partition
; int findValueOfPartition(int *nums, int numsSize)
; 排序后最优划分的两部分边界一定由相邻元素构成，答案为最小相邻差。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findValueOfPartition
findValueOfPartition:
    cmp     esi, 2
    jl      .zero

    ; 插入排序（本题 n <= 1000）
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .scan
    mov     edx, dword [rdi + rcx*4]
    mov     r8d, ecx
.inner:
    test    r8d, r8d
    jle     .place
    mov     eax, dword [rdi + r8*4 - 4]
    cmp     eax, edx
    jle     .place
    mov     dword [rdi + r8*4], eax
    dec     r8d
    jmp     .inner
.place:
    mov     dword [rdi + r8*4], edx
    inc     ecx
    jmp     .outer

.scan:
    mov     eax, 0x7fffffff         ; 最小差值
    mov     ecx, 1
.scan_loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    sub     edx, dword [rdi + rcx*4 - 4]
    cmp     edx, eax
    jge     .next
    mov     eax, edx
.next:
    inc     ecx
    jmp     .scan_loop

.done:
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
