; LeetCode 1207. Unique Number of Occurrences
; bool uniqueOccurrences(int *arr, int arrSize)
; 先统计每个值出现的次数，再检查这些次数是否两两不同。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax (0/1)

default rel

section .bss
align 4
occurrence_count:
    resd 2001
occurrence_seen:
    resb 1001

section .text
global uniqueOccurrences
uniqueOccurrences:
    lea     r8, [rel occurrence_count]
    lea     r9, [rel occurrence_seen]

    xor     eax, eax
.clear_count:
    cmp     eax, 2001
    jge     .clear_seen_init
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .clear_count

.clear_seen_init:
    xor     eax, eax
.clear_seen:
    cmp     eax, 1001
    jge     .count_init
    mov     byte [r9 + rax], 0
    inc     eax
    jmp     .clear_seen

.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .check_init
    mov     eax, dword [rdi + rcx*4]
    add     eax, 1000               ; 映射到 0..2000
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.check_init:
    xor     ecx, ecx
.check:
    cmp     ecx, 2001
    jge     .true
    mov     eax, dword [r8 + rcx*4]
    test    eax, eax
    jz      .next
    cmp     byte [r9 + rax], 0
    jne     .false
    mov     byte [r9 + rax], 1
.next:
    inc     ecx
    jmp     .check

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
