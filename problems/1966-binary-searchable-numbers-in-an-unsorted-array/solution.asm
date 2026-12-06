; LeetCode 1966. Binary Searchable Numbers in an Unsorted Array
; int binarySearchableNumbers(int *nums, int numsSize)
; 若某元素左侧所有元素都不大于它、右侧所有元素都不小于它，则无论二分
; 如何取中点都会命中它。预处理后缀最小值，再顺序扫描并维护前缀最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
suf_min: resd 100000

section .text
global binarySearchableNumbers
binarySearchableNumbers:
    push    rbx
    lea     rbx, [suf_min]

    ; 后缀最小值
    mov     r8d, esi
    dec     r8d
    mov     eax, dword [rdi + r8*4]
    mov     dword [rbx + r8*4], eax
    mov     ecx, r8d
    dec     ecx
.suf:
    test    ecx, ecx
    js      .scan
    mov     eax, dword [rdi + rcx*4]
    mov     edx, dword [rbx + rcx*4 + 4]
    cmp     eax, edx
    jle     .suf_store
    mov     eax, edx
.suf_store:
    mov     dword [rbx + rcx*4], eax
    dec     ecx
    jmp     .suf

.scan:
    mov     r9d, 0x80000000         ; 前缀最大值 = INT_MIN
    xor     r10d, r10d              ; 计数
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r9d
    jl      .next
    cmp     eax, dword [rbx + rcx*4]
    jg      .next
    inc     r10d
.next:
    cmp     eax, r9d
    jle     .next2
    mov     r9d, eax
.next2:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r10d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
