; LeetCode 1566. Detect Pattern of Length M Repeated K or More Times
; bool containsPattern(int *arr, int arrSize, int m, int k)
; 枚举起点 i，把 arr[i+j] 与 arr[i+j-m] 逐个比较；连续匹配 (k-1)*m 个即成功。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = m, ecx = k

default rel

section .text
global containsPattern
containsPattern:
    push    rbx
    push    r12
    mov     r12d, edx
    imul    r12d, ecx               ; mk = m * k
    mov     r10d, r12d
    sub     r10d, edx               ; need = (k-1) * m
    mov     r8d, esi
    sub     r8d, r12d               ; 最大起点
    js      .false_pop
    xor     r9d, r9d                ; i
.outer:
    cmp     r9d, r8d
    jg      .false_pop
    xor     ecx, ecx                ; 已匹配个数
    mov     r11d, r9d
    add     r11d, edx               ; j = i + m
    mov     eax, r9d
    add     eax, r12d               ; limit = i + m*k
.inner:
    cmp     r11d, eax
    jge     .inner_done
    mov     ebx, r11d
    sub     ebx, edx                ; j - m
    mov     ebx, dword [rdi + rbx*4]
    cmp     ebx, dword [rdi + r11*4]
    jne     .inner_done
    inc     ecx
    inc     r11d
    jmp     .inner
.inner_done:
    cmp     ecx, r10d
    je      .true_pop
    inc     r9d
    jmp     .outer

.true_pop:
    mov     eax, 1
    pop     r12
    pop     rbx
    ret
.false_pop:
    xor     eax, eax
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
