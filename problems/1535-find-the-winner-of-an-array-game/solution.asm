; LeetCode 1535. Find the Winner of an Array Game
; int getWinner(int *arr, int arrSize, int k)
; 维护当前擂主和连胜次数，依次挑战；连胜达到 k 次即返回。
; 若遍历完整个数组仍未达到 k，则当前擂主就是数组最大值。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k

default rel

section .text
global getWinner
getWinner:
    mov     r8d, dword [rdi]        ; 当前擂主
    xor     r9d, r9d                ; 连胜次数
    mov     ecx, 1                  ; 挑战者下标
.loop:
    cmp     r9d, edx
    jge     .done
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    jle     .lose
    mov     r8d, eax
    mov     r9d, 1
    jmp     .next
.lose:
    inc     r9d
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
