; LeetCode 1664. Ways to Make a Fair Array
; int waysToMakeFair(int *nums, int numsSize)
; 删除某个元素后，右侧元素的下标奇偶性会翻转。
; 用前缀和维护左侧偶数位/奇数位和，以及总和，逐位置判断即可。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global waysToMakeFair
waysToMakeFair:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    xor     eax, eax                ; totalEven
    xor     edx, edx                ; totalOdd
    xor     ecx, ecx
.sum:
    cmp     ecx, esi
    jge     .sum_done
    movsxd  r8, dword [rdi + rcx*4]
    test    ecx, 1
    jnz     .sum_odd
    add     rax, r8
    jmp     .sum_next
.sum_odd:
    add     rdx, r8
.sum_next:
    inc     ecx
    jmp     .sum

.sum_done:
    xor     r8, r8                  ; leftEven
    xor     r9, r9                  ; leftOdd
    xor     r10d, r10d              ; 方案数
    xor     ecx, ecx

.iter:
    cmp     ecx, esi
    jge     .done

    movsxd  r11, dword [rdi + rcx*4]

    ; 右侧（不含当前元素）的偶数位和 / 奇数位和
    mov     r14, rax
    sub     r14, r8
    mov     r15, rdx
    sub     r15, r9
    test    ecx, 1
    jnz     .i_odd
    sub     r14, r11                ; i 为偶数，当前元素属于偶数位
    jmp     .after_right
.i_odd:
    sub     r15, r11

.after_right:
    ; 删除后右侧奇偶翻转
    mov     r12, r8
    add     r12, r15                ; 新偶数位和 = leftEven + rightOdd
    mov     r13, r9
    add     r13, r14                ; 新奇数位和 = leftOdd + rightEven
    cmp     r12, r13
    jne     .no_count
    inc     r10d

.no_count:
    test    ecx, 1
    jnz     .left_odd
    add     r8, r11
    jmp     .next_iter
.left_odd:
    add     r9, r11

.next_iter:
    inc     ecx
    jmp     .iter

.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
