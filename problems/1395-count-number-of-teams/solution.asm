; LeetCode 1395. Count Number of Teams
; int numTeams(int *rating, int ratingSize)
; 枚举所有 i < j < k 的三元组，统计严格递增或严格递减的组合数。
;
; System V AMD64 ABI: rdi = rating, esi = ratingSize, 返回值 eax

default rel

section .text
global numTeams
numTeams:
    xor     eax, eax                ; 答案
    xor     ecx, ecx                ; i
.i:
    cmp     ecx, esi
    jge     .done
    lea     edx, [rcx + 1]          ; j
.j:
    cmp     edx, esi
    jge     .next_i
    lea     r8d, [rdx + 1]          ; k
.k:
    cmp     r8d, esi
    jge     .next_j

    mov     r9d, dword [rdi + rcx*4]
    mov     r10d, dword [rdi + rdx*4]
    mov     r11d, dword [rdi + r8*4]

    cmp     r9d, r10d
    jge     .try_dec
    cmp     r10d, r11d
    jge     .next_k
    inc     eax
    jmp     .next_k

.try_dec:
    cmp     r9d, r10d
    jle     .next_k
    cmp     r10d, r11d
    jle     .next_k
    inc     eax

.next_k:
    inc     r8d
    jmp     .k
.next_j:
    inc     edx
    jmp     .j
.next_i:
    inc     ecx
    jmp     .i
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
