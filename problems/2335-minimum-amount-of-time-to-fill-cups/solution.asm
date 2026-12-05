; LeetCode 2335. Minimum Amount of Time to Fill Cups
; int fillCups(int *amount, int amountSize)
; 每次最多接两杯不同的水。答案 = max(最大杯数, ceil(总杯数 / 2))。
;
; System V AMD64 ABI: rdi = amount, esi = amountSize, 返回值 eax

default rel

section .text
global fillCups
fillCups:
    xor     eax, eax                ; sum
    xor     r8d, r8d                ; maximum
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .calc
    mov     edx, dword [rdi + rcx*4]
    add     eax, edx
    cmp     edx, r8d
    jle     .skip
    mov     r8d, edx
.skip:
    inc     ecx
    jmp     .loop

.calc:
    lea     edx, [rax + 1]
    sar     edx, 1                  ; ceil(sum / 2)
    cmp     r8d, edx
    jge     .use_max
    mov     eax, edx
    ret

.use_max:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
