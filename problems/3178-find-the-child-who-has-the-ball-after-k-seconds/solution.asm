; LeetCode 3178. Find the Child Who Has the Ball After K Seconds
; int numberOfChild(int n, int k)
; 球在 0..n-1 之间往返，周期为 2*(n-1)。
; 令 t = k % (2*(n-1))：t < n 时位置为 t，否则为 2*(n-1) - t。
;
; System V AMD64 ABI: edi = n, esi = k, 返回值 eax

default rel

section .text
global numberOfChild
numberOfChild:
    lea     ecx, [rdi - 1]
    add     ecx, ecx                    ; cycle = 2 * (n - 1)
    mov     eax, esi
    xor     edx, edx
    div     ecx                         ; edx = k % cycle

    mov     eax, edx                    ; t
    cmp     eax, edi
    jl      .done
    lea     ecx, [rdi - 1]
    add     ecx, ecx
    sub     ecx, eax                    ; 2*(n-1) - t
    mov     eax, ecx

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
