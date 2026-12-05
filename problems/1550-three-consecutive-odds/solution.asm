; LeetCode 1550. Three Consecutive Odds
; bool threeConsecutiveOdds(int *arr, int arrSize)
; 扫描数组，维护当前连续奇数的长度，达到 3 即返回 true。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax (0/1)

default rel

section .text
global threeConsecutiveOdds
threeConsecutiveOdds:
    xor     eax, eax                ; current run length
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .no
    test    dword [rdi + rcx*4], 1
    jz      .reset
    inc     eax
    cmp     eax, 3
    je      .yes
    jmp     .next

.reset:
    xor     eax, eax

.next:
    inc     ecx
    jmp     .loop

.no:
    xor     eax, eax
    ret

.yes:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
