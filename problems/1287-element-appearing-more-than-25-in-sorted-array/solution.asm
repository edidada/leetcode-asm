; LeetCode 1287. Element Appearing More Than 25% In Sorted Array
; int findSpecialInteger(int *arr, int arrSize)
; 数组有序，因此相同元素连续出现。顺序统计每段长度，
; 一旦某段长度超过 arrSize / 4 就返回该值。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

default rel

section .text
global findSpecialInteger
findSpecialInteger:
    mov     eax, dword [rdi]        ; 当前值
    mov     edx, 1                  ; 当前段长度
    mov     r8d, esi
    shr     r8d, 2                  ; arrSize / 4
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r9d, dword [rdi + rcx*4]
    cmp     r9d, eax
    jne     .new_run

    inc     edx
    cmp     edx, r8d
    jg      .done
    jmp     .next

.new_run:
    mov     eax, r9d
    mov     edx, 1
    cmp     edx, r8d
    jg      .done

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
