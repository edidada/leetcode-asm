; LeetCode 1228. Missing Number In Arithmetic Progression
; int missingNumber(int *arr, int arrSize)
; 缺失值一定在数列内部，因此最小值和最大值就是完整等差数列的首末项。
; 用完整数列的和减去实际数组的和即可，输入顺序不影响结果。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

default rel

section .text
global missingNumber
missingNumber:
    mov     r8, 0                   ; 实际元素和
    mov     r9d, dword [rdi]        ; 最小值
    mov     r10d, r9d               ; 最大值
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .after
    mov     eax, dword [rdi + rcx*4]
    movsxd  rdx, eax
    add     r8, rdx
    cmp     eax, r9d
    jge     .check_max
    mov     r9d, eax
.check_max:
    cmp     eax, r10d
    jle     .next
    mov     r10d, eax
.next:
    inc     ecx
    jmp     .loop

.after:
    lea     edx, [rsi + 1]          ; 完整数列长度
    movsxd  rdx, edx
    mov     eax, r9d
    add     eax, r10d               ; 首项 + 末项
    movsxd  rax, eax
    imul    rax, rdx                ; 长度 * (首项 + 末项)
    sar     rax, 1                  ; 完整数列和
    sub     rax, r8                 ; 缺失值
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
