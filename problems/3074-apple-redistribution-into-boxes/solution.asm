; LeetCode 3074. Apple Redistribution into Boxes
; int minimumBoxes(int *apple, int appleSize, int *capacity, int capacitySize)
; 统计苹果总数，将箱子容量升序排序后从大到小累加，直到装下所有苹果。
;
; System V AMD64 ABI: rdi = apple, esi = appleSize,
;                     rdx = capacity, ecx = capacitySize

default rel

section .text
global minimumBoxes
minimumBoxes:
    xor     r8d, r8d                ; 苹果总数
    xor     eax, eax
.sum:
    cmp     eax, esi
    jge     .sum_done
    add     r8d, dword [rdi + rax*4]
    inc     eax
    jmp     .sum

.sum_done:
    mov     r10d, r8d               ; 保存苹果总数（sort_i32 不会修改 r10）
    mov     rdi, rdx                ; capacity
    mov     esi, ecx                ; capacitySize
    sub     rsp, 8
    call    sort_i32
    add     rsp, 8

    xor     eax, eax                ; 已使用的箱子数
    xor     r8d, r8d                ; 已覆盖的容量
    mov     ecx, esi
    dec     ecx                     ; 从最大容量开始
.loop:
    cmp     r8d, r10d
    jge     .done
    cmp     ecx, 0
    jl      .done
    add     r8d, dword [rdi + rcx*4]
    dec     ecx
    inc     eax
    jmp     .loop

.done:
    ret

; 插入排序：rdi = 数组, esi = 长度，按升序原地排序
sort_i32:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx*4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx*4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    lea     r9d, [rdx + 1]
    mov     dword [rdi + r9*4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
