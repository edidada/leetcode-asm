; LeetCode 2399. Check Distances Between Same Letters
; bool checkDistances(char *s, int *distance, int distanceSize)
; 记录每个字母第一次出现的下标；第二次出现时检查间隔是否等于 distance。
; 间隔 = 第二次下标 - 第一次下标 - 1。
;
; System V AMD64 ABI: rdi = s, rsi = distance, edx = distanceSize, 返回值 eax

default rel

section .bss
checkdist_first:
    resd 26

section .text
global checkDistances
checkDistances:
    lea     r8, [rel checkdist_first]
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .scan
    mov     dword [r8 + rcx*4], -1
    inc     ecx
    jmp     .zero

.scan:
    xor     ecx, ecx                ; string index
.scan_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .true
    sub     eax, 'a'
    cmp     dword [r8 + rax*4], -1
    jne     .second

    mov     dword [r8 + rax*4], ecx
    inc     ecx
    jmp     .scan_loop

.second:
    mov     r9d, dword [r8 + rax*4]
    mov     r10d, ecx
    sub     r10d, r9d
    dec     r10d                    ; gap
    cmp     dword [rsi + rax*4], r10d
    jne     .false
    inc     ecx
    jmp     .scan_loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
