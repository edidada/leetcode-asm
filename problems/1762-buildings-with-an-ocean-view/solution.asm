; LeetCode 1762. Buildings With an Ocean View
; int *findBuildings(int *heights, int heightsSize, int *returnSize)
; 从右往左扫描，维护右侧最高楼高度。当前楼严格高于右侧所有楼时拥有海景。
; 收集到的下标是逆序的，最后再翻转成升序。
;
; System V AMD64 ABI: rdi = heights, esi = heightsSize, rdx = returnSize

default rel

section .bss
align 4
ocean_buf:
    resd 100000

section .text
global findBuildings
findBuildings:
    mov     r11, rdx                ; returnSize 指针
    mov     dword [r11], 0
    lea     r8, [rel ocean_buf]
    test    esi, esi
    jle     .empty

    mov     ecx, esi
    dec     ecx                     ; i = n - 1
    mov     r9d, -1                 ; 右侧最高高度
    xor     r10d, r10d              ; 结果数量

.loop:
    test    ecx, ecx
    js      .reverse
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r9d
    jle     .next
    mov     dword [r8 + r10*4], ecx
    inc     r10d
    mov     r9d, eax
.next:
    dec     ecx
    jmp     .loop

.reverse:
    xor     ecx, ecx
    mov     edx, r10d
    dec     edx
.rev_loop:
    cmp     ecx, edx
    jge     .done
    mov     eax, dword [r8 + rcx*4]
    mov     r9d, dword [r8 + rdx*4]
    mov     dword [r8 + rcx*4], r9d
    mov     dword [r8 + rdx*4], eax
    inc     ecx
    dec     edx
    jmp     .rev_loop

.done:
    mov     dword [r11], r10d
.empty:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
