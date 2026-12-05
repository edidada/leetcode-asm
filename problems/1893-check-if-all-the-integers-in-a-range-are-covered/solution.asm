; LeetCode 1893. Check if All the Integers in a Range Are Covered
; bool isCovered(int **ranges, int rangesSize, int *rangesColSize,
;                int left, int right)
; 用布尔数组标记 1..50 中被区间覆盖的数，再检查 [left, right] 是否全部被标记。
;
; System V AMD64 ABI: rdi = ranges, esi = rangesSize, rdx = rangesColSize,
;                     ecx = left, r8d = right, 返回值 eax = 0/1

default rel

section .bss
covered:
    resb 51                         ; 下标 1..50

section .text
global isCovered
isCovered:
    lea     r9, [rel covered]

    xor     eax, eax
.zero:
    cmp     eax, 51
    jge     .scan
    mov     byte [r9 + rax], 0
    inc     eax
    jmp     .zero

.scan:
    xor     eax, eax                ; 区间下标
.loop:
    cmp     eax, esi
    jge     .check
    mov     r10, qword [rdi + rax*8]
    mov     r11d, dword [r10]       ; lo
    mov     r10d, dword [r10 + 4]   ; hi

.mark:
    cmp     r11d, r10d
    jg      .next
    mov     byte [r9 + r11], 1
    inc     r11d
    jmp     .mark

.next:
    inc     eax
    jmp     .loop

.check:
    mov     eax, ecx
.check_loop:
    cmp     eax, r8d
    jg      .true
    cmp     byte [r9 + rax], 0
    je      .false
    inc     eax
    jmp     .check_loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
