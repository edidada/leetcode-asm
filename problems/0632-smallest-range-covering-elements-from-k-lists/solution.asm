; 632. Smallest Range Covering Elements from K Lists
; int *smallestRange(int **nums, int numsSize, int *numsColSize, int *returnSize)
; 把所有元素按 (值, 所属列表) 打包成 8 字节记录，整体排序后做滑动窗口：
; 窗口内覆盖全部 k 个列表时更新最优区间，随后从左侧逐个弹出直到不再全覆盖。
section .text
global smallestRange

extern qsort
extern memset

; int cmp632(const void *a, const void *b) —— 只比较记录里的值
cmp632:
    mov eax, [rdi]
    mov edx, [rsi]
    sub eax, edx
    ret

smallestRange:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov [rsp + 0], rcx           ; returnSize
    mov [rsp + 40], rdi          ; nums
    mov [rsp + 48], rdx          ; numsColSize
    mov r14d, esi                ; k

    lea rbx, [rel rec632]
    xor r12d, r12d               ; 记录数
    xor ecx, ecx                 ; 列表下标
.fill_outer:
    cmp ecx, r14d
    jge .fill_done
    mov rax, [rsp + 40]
    mov rsi, [rax + rcx * 8]     ; nums[list]
    mov rax, [rsp + 48]
    mov r9d, [rax + rcx * 4]     ; 该列表长度
    xor edx, edx
.fill_inner:
    cmp edx, r9d
    jge .next_list
    mov eax, [rsi + rdx * 4]
    mov r10d, r12d
    mov [rbx + r10 * 8], eax     ; 值
    mov [rbx + r10 * 8 + 4], ecx ; 所属列表
    inc r12d
    inc edx
    jmp .fill_inner
.next_list:
    inc ecx
    jmp .fill_outer
.fill_done:

    lea rdi, [rel rec632]
    mov esi, r12d
    mov edx, 8
    lea rcx, [rel cmp632]
    call qsort wrt ..plt

    lea r13, [rel cnt632]
    lea rdi, [rel cnt632]
    xor esi, esi
    mov edx, 1005 * 4
    call memset wrt ..plt

    mov dword [rsp + 32], 0      ; i
    mov dword [rsp + 8], 0       ; j
    xor r9d, r9d                 ; have
    mov dword [rsp + 24], 0x7fffffff ; best
    mov dword [rsp + 20], 0      ; bestL
    mov dword [rsp + 16], 0      ; bestR
.window:
    mov r10d, [rsp + 8]
    cmp r10d, r12d
    jge .finish
    mov ecx, [rbx + r10 * 8 + 4] ; 新进入窗口的列表
    mov eax, [r13 + rcx * 4]
    test eax, eax
    jnz .no_new_list
    inc r9d
.no_new_list:
    inc eax
    mov [r13 + rcx * 4], eax      ; cnt[list] = eax

    cmp r9d, r14d
    jne .advance
.shrink:
    mov r11d, [rsp + 32]         ; i
    mov eax, [rbx + r11 * 8]     ; 左端值
    mov edx, [rbx + r10 * 8]     ; 右端值
    sub edx, eax                 ; diff
    cmp edx, [rsp + 24]
    jge .shrink_pop
    mov [rsp + 24], edx
    mov [rsp + 20], eax
    mov edx, [rbx + r10 * 8]
    mov [rsp + 16], edx
.shrink_pop:
    mov ecx, [rbx + r11 * 8 + 4]
    dec dword [r13 + rcx * 4]
    inc r11d
    mov [rsp + 32], r11d
    cmp dword [r13 + rcx * 4], 0
    jne .shrink
    dec r9d
.advance:
    inc r10d
    mov [rsp + 8], r10d
    jmp .window

.finish:
    lea rax, [rel ans632]
    mov ecx, [rsp + 20]
    mov [rax], ecx
    mov ecx, [rsp + 16]
    mov [rax + 4], ecx
    mov rdi, [rsp + 0]
    mov dword [rdi], 2
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

section .bss
rec632: resd 800010
cnt632: resd 1005
ans632: resd 2

section .note.GNU-stack noalloc noexec nowrite progbits
