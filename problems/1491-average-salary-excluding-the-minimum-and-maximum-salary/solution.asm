; LeetCode 1491. Average Salary Excluding the Minimum and Maximum Salary
; double average(int *salary, int salarySize)
; 求和同时记录最大、最小值，(sum - max - min) / (n - 2)。
;
; System V AMD64 ABI: rdi = salary, esi = salarySize

default rel

section .text
global average
average:
    mov     eax, [rdi]              ; 初值取第一个元素
    mov     r8d, eax                ; min
    mov     r9d, eax                ; max
    mov     eax, 0                  ; sum
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .calc
    movsxd  rdx, ecx
    mov     edx, [rdi + rdx*4]
    add     eax, edx
    cmp     edx, r8d
    jge     .nomin
    mov     r8d, edx
.nomin:
    cmp     edx, r9d
    jle     .nomax
    mov     r9d, edx
.nomax:
    inc     ecx
    jmp     .loop
.calc:
    sub     eax, r8d
    sub     eax, r9d                ; 去掉最值后的总和
    mov     edx, esi
    sub     edx, 2
    cvtsi2sd xmm0, eax
    cvtsi2sd xmm1, edx
    divsd   xmm0, xmm1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits