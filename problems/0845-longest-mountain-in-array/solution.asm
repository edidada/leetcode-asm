; LeetCode 845. Longest Mountain in Array
; int longestMountain(int* arr, int arrSize)
;
; 扫描山脚：找到 arr[i-1] < arr[i] > arr[i+1] 的山顶，左右展开取长度。

section .text
global longestMountain
longestMountain:
    xor     r8d, r8d           ; 答案
    mov     r9d, 1             ; i
.loop:
    lea     eax, [esi - 1]
    cmp     r9d, eax
    jge     .done
    movsxd  rax, r9d
    mov     r10d, [rdi + rax*4]        ; arr[i]
    mov     r11d, [rdi + rax*4 - 4]    ; arr[i-1]
    cmp     r11d, r10d
    jge     .next
    mov     ecx, [rdi + rax*4 + 4]     ; arr[i+1]
    cmp     r10d, ecx
    jle     .next

    ; 左端点
    mov     ecx, r9d
    dec     ecx
.left:
    test    ecx, ecx
    jle     .ldone
    movsxd  rax, ecx
    mov     r11d, [rdi + rax*4]
    mov     r10d, [rdi + rax*4 - 4]
    cmp     r10d, r11d
    jge     .ldone
    dec     ecx
    jmp     .left
.ldone:
    ; 右端点
    mov     edx, r9d
    inc     edx
.right:
    lea     eax, [esi - 1]
    cmp     edx, eax
    jge     .rdone
    movsxd  rax, edx
    mov     r11d, [rdi + rax*4]
    mov     r10d, [rdi + rax*4 + 4]
    cmp     r10d, r11d
    jge     .rdone
    inc     edx
    jmp     .right
.rdone:
    mov     r10d, edx
    sub     r10d, ecx
    inc     r10d
    cmp     r10d, r8d
    jle     .next2
    mov     r8d, r10d
.next2:
    mov     r9d, edx
    jmp     .loop
.next:
    inc     r9d
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits