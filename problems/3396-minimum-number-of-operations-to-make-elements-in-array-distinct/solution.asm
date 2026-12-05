; LeetCode 3396. Minimum Number of Operations to Make Elements in Array Distinct
; int minimumOperationsDistinct(int *nums, int numsSize)
; 每次删除前 3 个元素。从 0 次开始，检查剩余后缀是否所有元素互不相同。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimumOperationsDistinct
minimumOperationsDistinct:
    xor     r8d, r8d                ; ops

.outer:
    lea     r9d, [r8 + r8*2]        ; start = ops * 3
    cmp     r9d, esi
    jge     .done                   ; 后缀为空，视为互不相同
    mov     r10d, r9d               ; i = start

.i_loop:
    cmp     r10d, esi
    jge     .done
    lea     r11d, [r10 + 1]         ; j = i + 1

.j_loop:
    cmp     r11d, esi
    jge     .i_next
    mov     eax, dword [rdi + r10*4]
    cmp     eax, dword [rdi + r11*4]
    je      .duplicate
    inc     r11d
    jmp     .j_loop

.i_next:
    inc     r10d
    jmp     .i_loop

.duplicate:
    inc     r8d                     ; 再删除一个三元组
    jmp     .outer

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
