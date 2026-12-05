; LeetCode 1854. Maximum Population Year
; int maximumPopulation(int **logs, int logsSize, int *logsColSize)
; 用差分数组记录每个年份的人口变化，再前缀求和，找人口最多的最早年份。
;
; System V AMD64 ABI: rdi = logs, esi = logsSize, rdx = logsColSize,
;                     返回值 eax

default rel

section .bss
align 4
population_diff:
    resd 102                        ; 年份 1950..2051

section .text
global maximumPopulation
maximumPopulation:
    lea     r8, [rel population_diff]

    xor     eax, eax
.zero:
    cmp     eax, 102
    jge     .scan
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.scan:
    xor     r9d, r9d                ; 日志下标
.loop:
    cmp     r9d, esi
    jge     .prefix
    mov     rax, qword [rdi + r9*8]
    mov     r10d, dword [rax]       ; 出生年
    mov     r11d, dword [rax + 4]   ; 死亡年（不含）
    sub     r10d, 1950
    sub     r11d, 1950
    inc     dword [r8 + r10*4]
    dec     dword [r8 + r11*4]
    inc     r9d
    jmp     .loop

.prefix:
    xor     r9d, r9d                ; 当前人口
    xor     r10d, r10d              ; 最大人口
    xor     r11d, r11d              ; 最大人口对应的年份下标
    xor     eax, eax                ; 年份下标
.ploop:
    cmp     eax, 101                ; 1950..2050 共 101 年
    jge     .done
    add     r9d, dword [r8 + rax*4]
    cmp     r9d, r10d
    jle     .pnext
    mov     r10d, r9d
    mov     r11d, eax
.pnext:
    inc     eax
    jmp     .ploop

.done:
    mov     eax, r11d
    add     eax, 1950
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
