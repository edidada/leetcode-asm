; LeetCode 1346. Check If N and Its Double Exist
; bool checkIfExist(int *arr, int arrSize)
; 双重循环枚举下标 i、j（i != j），检查 arr[i] == 2 * arr[j]。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax (0/1)

default rel

section .text
global checkIfExist
checkIfExist:
    xor     r8d, r8d                ; i
.outer:
    cmp     r8d, esi
    jge     .false
    xor     r9d, r9d                ; j
.inner:
    cmp     r9d, esi
    jge     .next_i
    cmp     r8d, r9d
    je      .next_j
    mov     eax, dword [rdi + r8*4]
    mov     ecx, dword [rdi + r9*4]
    shl     ecx, 1                  ; 2 * arr[j]
    cmp     eax, ecx
    je      .true
.next_j:
    inc     r9d
    jmp     .inner
.next_i:
    inc     r8d
    jmp     .outer

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
