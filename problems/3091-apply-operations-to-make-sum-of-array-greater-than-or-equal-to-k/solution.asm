; LeetCode 3091. Apply Operations to Make Sum of Array Greater Than or Equal to k
; int minOperationsSum(int k)
; 先把 1 增加到 x（x - 1 次），再复制 x 若干次。需要
; (copies + 1) * x >= k，枚举 x 取最小总操作数。
;
; System V AMD64 ABI: edi = k, 返回值 eax

default rel

section .text
global minOperationsSum
minOperationsSum:
    mov     r8d, edi                ; k
    mov     r9d, 0x7fffffff         ; best
    mov     ecx, 1                  ; x
.loop:
    cmp     ecx, r8d
    jg      .done
    mov     eax, r8d
    add     eax, ecx
    dec     eax                     ; k + x - 1
    xor     edx, edx
    div     ecx                     ; ceil(k / x)
    dec     eax                     ; 复制次数
    lea     edx, [rcx - 1]          ; x - 1 次自增
    add     eax, edx
    cmp     eax, r9d
    jge     .next
    mov     r9d, eax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
