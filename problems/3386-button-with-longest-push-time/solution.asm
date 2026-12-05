; LeetCode 3386. Button with Longest Push Time
; int buttonWithLongestTime(int **events, int eventsSize, int *eventsColSize)
; events[i] = [按钮编号, 按下时刻]。持续时间为相邻时刻之差
; （第一个事件从 0 算起），取最长的；长度相同取编号最小。
;
; System V AMD64 ABI: rdi = events, esi = eventsSize, rdx = eventsColSize

default rel

section .text
global buttonWithLongestTime
buttonWithLongestTime:
    mov     r8, qword [rdi]         ; events[0]
    mov     r9d, dword [r8]         ; best_button = events[0][0]
    mov     r10d, dword [r8 + 4]    ; best_time = events[0][1]
    mov     edx, dword [r8 + 4]     ; prev_time
    mov     r11d, 1                 ; i = 1

.loop:
    cmp     r11d, esi
    jge     .done
    mov     rcx, qword [rdi + r11*8]
    mov     r8d, dword [rcx]        ; button
    mov     eax, dword [rcx + 4]    ; time
    mov     ecx, eax
    sub     ecx, edx                ; duration = time - prev_time
    mov     edx, eax                ; prev_time = time
    cmp     ecx, r10d
    jl      .next                   ; 更短，忽略
    jg      .better                 ; 更长，直接更新
    cmp     r8d, r9d
    jge     .next                   ; 长度相同且编号不更小
.better:
    mov     r10d, ecx
    mov     r9d, r8d
.next:
    inc     r11d
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
