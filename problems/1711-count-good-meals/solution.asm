; LeetCode 1711. Count Good Meals
; int countPairsMeals(int *deliciousness, int deliciousnessSize)
; 两数之和必须是 2 的幂。枚举不超过 2^21 的每个 2 的幂，
; 用计数数组查询能和当前值配对的已出现元素个数。
;
; System V AMD64 ABI: rdi = deliciousness, esi = size, 返回值 eax

default rel

%define MEAL_MAX 1048577

section .bss
align 4
meal_counts:
    resd MEAL_MAX

section .text
global countPairsMeals
countPairsMeals:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12, rdi                ; deliciousness
    mov     r13d, esi               ; size
    lea     r8, [rel meal_counts]

    ; 清空计数数组
    xor     eax, eax
    mov     rdi, r8
    mov     ecx, MEAL_MAX
    rep stosd

    xor     r14, r14                ; 答案
    xor     ebx, ebx                ; i

.outer:
    cmp     ebx, r13d
    jge     .done

    mov     r10d, dword [r12 + rbx*4] ; v
    mov     r9d, 1                     ; power = 1

.power:
    cmp     r9d, 2097152               ; 2^21
    jg      .after_power
    mov     eax, r9d
    sub     eax, r10d                  ; 需要的配对值
    js      .next_power
    cmp     eax, 1048576               ; 超过最大可能值则不可能出现
    jg      .next_power
    mov     ecx, dword [r8 + rax*4]
    add     r14, rcx

.next_power:
    shl     r9d, 1
    jmp     .power

.after_power:
    inc     dword [r8 + r10*4]
    inc     ebx
    jmp     .outer

.done:
    mov     eax, r14d
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
