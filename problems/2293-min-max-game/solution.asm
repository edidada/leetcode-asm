; LeetCode 2293. Min Max Game
; int minMaxGame(int *nums, int numsSize)
; 按题意原地模拟：每轮长度减半，偶数下标取 min，奇数下标取 max。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minMaxGame
minMaxGame:
    mov     r8d, esi                ; 当前长度

.round:
    cmp     r8d, 1
    jle     .done
    mov     r9d, 0                  ; 新数组下标 i
    mov     r10d, r8d
    shr     r10d, 1                 ; 新长度

.pair:
    cmp     r9d, r10d
    jge     .next_round
    mov     ecx, r9d
    add     ecx, ecx                ; 2*i
    mov     eax, dword [rdi + rcx*4]
    mov     edx, dword [rdi + rcx*4 + 4]

    test    r9d, 1
    jnz     .take_max
    cmp     eax, edx                ; 偶数下标取较小值
    jle     .store
    mov     eax, edx
    jmp     .store
.take_max:
    cmp     eax, edx                ; 奇数下标取较大值
    jge     .store
    mov     eax, edx
.store:
    mov     dword [rdi + r9*4], eax
    inc     r9d
    jmp     .pair

.next_round:
    shr     r8d, 1
    jmp     .round

.done:
    mov     eax, dword [rdi]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
