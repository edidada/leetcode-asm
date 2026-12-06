; LeetCode 2280. Minimum Lines to Represent a Line Chart
; int minimumLines(int **stockPrices, int stockPricesSize,
;                  int *stockPricesColSize)
; 输入已按天数升序排列。相邻两点确定一条斜率。
; 从第三个点开始，用交叉相乘比较相邻斜率是否相同：
;   (p[i-1]-p[i-2]) * (d[i]-d[i-1])
;     == (p[i]-p[i-1]) * (d[i-1]-d[i-2])
; 每次斜率变化都需要新的一条线。用 64 位乘法避免溢出。
;
; System V AMD64 ABI: rdi = stockPrices, esi = stockPricesSize,
;                     rdx = stockPricesColSize, 返回值 eax

default rel

section .text
global minimumLines
minimumLines:
    cmp     esi, 2
    jl      .zero
    mov     eax, 1                      ; 至少一条线
    mov     ecx, 2                      ; i = 2

.loop:
    cmp     ecx, esi
    jge     .done

    mov     r8, qword [rdi + rcx*8 - 8]     ; row i-1
    mov     r9, qword [rdi + rcx*8 - 16]    ; row i-2
    mov     r10, qword [rdi + rcx*8]        ; row i

    mov     r11d, dword [r8]                ; d[i-1]
    sub     r11d, dword [r9]                ; dx1
    mov     edx, dword [r8 + 4]             ; p[i-1]
    sub     edx, dword [r9 + 4]             ; dy1

    mov     r9d, dword [r10]                ; d[i]
    sub     r9d, dword [r8]                 ; dx2
    mov     r10d, dword [r10 + 4]           ; p[i]
    sub     r10d, dword [r8 + 4]            ; dy2

    movsxd  rdx, edx
    movsxd  r9, r9d
    imul    rdx, r9                         ; dy1 * dx2
    movsxd  r10, r10d
    movsxd  r11, r11d
    imul    r10, r11                        ; dy2 * dx1
    cmp     rdx, r10
    je      .same_line
    inc     eax
.same_line:
    inc     ecx
    jmp     .loop

.done:
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
