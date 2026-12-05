; LeetCode 2053. Kth Distinct String in an Array
; char *kthDistinct(char **arr, int arrSize, int k)
; 对每个字符串统计出现次数，返回第 k 个只出现一次的字符串；不存在则返回空串。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k, 返回值 rax

default rel

section .rodata
kth_distinct_empty:
    db 0

section .text
global kthDistinct
kthDistinct:
    push    r12
    mov     r10d, edx               ; k
    xor     r8d, r8d                ; i = 0

.outer:
    cmp     r8d, esi
    jge     .not_found
    mov     r11, qword [rdi + r8*8] ; candidate = arr[i]
    xor     r9d, r9d                ; count = 0
    xor     ecx, ecx                ; j = 0

.inner:
    cmp     ecx, esi
    jge     .counted
    mov     rax, r11
    mov     rdx, qword [rdi + rcx*8]

.compare:
    mov     r12b, byte [rax]
    cmp     r12b, byte [rdx]
    jne     .next_j
    test    r12b, r12b
    jz      .equal
    inc     rax
    inc     rdx
    jmp     .compare

.equal:
    inc     r9d

.next_j:
    inc     ecx
    jmp     .inner

.counted:
    cmp     r9d, 1
    jne     .next_i
    dec     r10d
    jz      .found

.next_i:
    inc     r8d
    jmp     .outer

.found:
    mov     rax, qword [rdi + r8*8]
    pop     r12
    ret

.not_found:
    lea     rax, [rel kth_distinct_empty]
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
