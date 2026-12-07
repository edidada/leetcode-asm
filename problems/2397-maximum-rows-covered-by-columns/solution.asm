; LeetCode 2397. Maximum Rows Covered by Columns
; int maximumRows(int **matrix, int matrixSize, int *matrixColSize, int numSelect)
; 把每一行压缩成列位掩码，再枚举所有大小为 numSelect 的列集合，统计被完全覆盖的行数。
;
; System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize,
;                    ecx = numSelect, 返回值 eax

default rel

section .bss
align 8
mr_rows:
    resd 32

section .text
global maximumRows
maximumRows:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; matrixSize
    mov     r13d, ecx               ; numSelect
    mov     ebx, dword [rdx]        ; 列数 n
    lea     r14, [rel mr_rows]

    ; 构造每行的位掩码
    xor     ecx, ecx
.build_rows:
    cmp     ecx, r12d
    jge     .enum_setup
    mov     r8, qword [rdi + rcx * 8]
    xor     eax, eax
    xor     edx, edx
.build_cols:
    cmp     edx, ebx
    jge     .store_row
    cmp     dword [r8 + rdx * 4], 0
    je      .next_col
    bts     eax, edx                ; 第 edx 列被占用
.next_col:
    inc     edx
    jmp     .build_cols
.store_row:
    mov     dword [r14 + rcx * 4], eax
    inc     ecx
    jmp     .build_rows

.enum_setup:
    mov     r15d, 1
    mov     ecx, ebx
    shl     r15d, cl                ; 列集合总数 2^n
    xor     ebp, ebp                ; 当前列集合
    xor     r8d, r8d                ; 最优覆盖行数

.enum:
    cmp     ebp, r15d
    jge     .done

    ; 统计当前列集合的 popcount
    mov     eax, ebp
    xor     edx, edx
.popcount:
    test    eax, eax
    jz      .pc_done
    mov     ecx, eax
    and     ecx, 1
    add     edx, ecx
    shr     eax, 1
    jmp     .popcount
.pc_done:
    cmp     edx, r13d
    jne     .enum_next

    mov     eax, ebp
    not     eax                     ; 未选中的列
    xor     r9d, r9d                ; 覆盖行计数
    xor     r10d, r10d
.count_rows:
    cmp     r10d, r12d
    jge     .count_done
    mov     edx, dword [r14 + r10 * 4]
    and     edx, eax
    jnz     .row_skip               ; 该行仍有未覆盖的 1
    inc     r9d
.row_skip:
    inc     r10d
    jmp     .count_rows
.count_done:
    cmp     r9d, r8d
    jle     .enum_next
    mov     r8d, r9d
.enum_next:
    inc     ebp
    jmp     .enum

.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
