; LeetCode 2381. Shifting Letters II
; char *shiftingLetters(char *s, int **shifts, int shiftsSize, int *shiftsColSize)
; 用差分数组处理区间位移：对每个 [l, r, dir]，在 diff[l] 加上 +1/-1，
; 在 diff[r + 1] 减去同样的值。最后求前缀和得到每个下标的总位移，
; 对 26 取模后写回字符。
;
; System V AMD64 ABI: rdi = s, rsi = shifts, edx = shiftsSize, rcx = shiftsColSize

default rel

section .bss
align 4
sh_diff:
    resd 100002
sh_buf:
    resb 100002

section .text
global shiftingLetters
shiftingLetters:
    push    rbx
    xor     r8d, r8d                ; length
.len:
    cmp     byte [rdi + r8], 0
    je      .len_done
    inc     r8d
    jmp     .len
.len_done:
    lea     r9, [rel sh_diff]
    xor     ecx, ecx
.zero:
    cmp     ecx, r8d
    jg      .zero_done
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .zero
.zero_done:
    xor     ecx, ecx                ; shift index
.shifts:
    cmp     ecx, edx
    jge     .shifts_done
    mov     rax, [rsi + rcx*8]
    mov     r10d, [rax]             ; l
    mov     r11d, [rax + 4]         ; r
    mov     eax, [rax + 8]          ; direction
    test    eax, eax
    jz      .backward
    mov     eax, 1
    jmp     .apply
.backward:
    mov     eax, -1
.apply:
    add     dword [r9 + r10*4], eax
    sub     dword [r9 + r11*4 + 4], eax
    inc     ecx
    jmp     .shifts
.shifts_done:
    lea     r10, [rel sh_buf]
    xor     ecx, ecx                ; index
    xor     r11d, r11d              ; running shift
    mov     ebx, 26
.prefix:
    cmp     ecx, r8d
    jge     .prefix_done
    add     r11d, [r9 + rcx*4]
    movsx   eax, byte [rdi + rcx]
    sub     eax, 'a'
    add     eax, r11d
    add     eax, 130000             ; make sure the value is positive
    xor     edx, edx
    div     ebx
    add     edx, 'a'
    mov     [r10 + rcx], dl
    inc     ecx
    jmp     .prefix
.prefix_done:
    mov     byte [r10 + r8], 0
    mov     rax, r10
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
