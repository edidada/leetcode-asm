; LeetCode 1497. Check If Array Pairs Are Divisible by k
; bool canArrange(int *arr, int arrSize, int k)
; 统计每个余数出现的次数：余数 0 必须成对；r 与 k-r 的个数必须相等；
; 若 k 为偶数，余数 k/2 也必须成对。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k

default rel

section .bss
arrange_cnt:
    resd 100001

section .text
global canArrange
canArrange:
    mov     r9d, edx                ; 保存 k
    lea     r8, [rel arrange_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, r9d
    jge     .count_init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .check_zero
    mov     eax, dword [rdi + rcx*4]
    cdq
    idiv    r9d
    mov     eax, edx                ; C 语义下的余数
    test    eax, eax
    jns     .nonneg
    add     eax, r9d
.nonneg:
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.check_zero:
    test    dword [r8], 1
    jnz     .false
    mov     ecx, 1
    mov     r10d, r9d
    shr     r10d, 1                 ; k / 2
.half:
    cmp     ecx, r10d
    jge     .even_check
    mov     eax, r9d
    sub     eax, ecx                ; k - r
    mov     r11d, dword [r8 + rcx*4]
    cmp     r11d, dword [r8 + rax*4]
    jne     .false
    inc     ecx
    jmp     .half

.even_check:
    test    r9d, 1
    jnz     .true
    mov     eax, dword [r8 + r10*4]
    test    eax, 1
    jnz     .false
.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
