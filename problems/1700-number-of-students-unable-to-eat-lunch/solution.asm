; LeetCode 1700. Number of Students Unable to Eat Lunch
; int countStudents(int *students, int studentsSize,
;                   int *sandwiches, int sandwichesSize)
; 用计数模拟环形队列：分别统计偏好 0 和 1 的学生人数，
; 按三明治顺序消耗；当队首三明治无人接受时停止。
;
; System V AMD64 ABI: rdi = students, esi = studentsSize,
;                     rdx = sandwiches, ecx = sandwichesSize

default rel

section .text
global countStudents
countStudents:
    xor     r8d, r8d                ; preference 0 count
    xor     r9d, r9d                ; preference 1 count
    xor     r10d, r10d              ; i = 0

.count:
    cmp     r10d, esi
    jge     .serve
    cmp     dword [rdi + r10*4], 0
    jne     .one
    inc     r8d
    jmp     .count_next
.one:
    inc     r9d
.count_next:
    inc     r10d
    jmp     .count

.serve:
    xor     r10d, r10d              ; sandwich index
.serve_loop:
    cmp     r10d, ecx
    jge     .done
    mov     r11d, dword [rdx + r10*4]
    test    r11d, r11d
    jnz     .serve_one
    test    r8d, r8d
    jz      .done
    dec     r8d
    jmp     .serve_next
.serve_one:
    test    r9d, r9d
    jz      .done
    dec     r9d
.serve_next:
    inc     r10d
    jmp     .serve_loop

.done:
    mov     eax, r8d
    add     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
