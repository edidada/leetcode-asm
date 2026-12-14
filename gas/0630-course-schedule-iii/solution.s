.intel_syntax noprefix
# LeetCode 630. Course Schedule III

.bss
.balign 8
heap630: .zero 40020
.text
.globl scheduleCourse
.extern qsort

# cmp630(rdi = p1, esi = p2) -> 按 lastDay 升序
cmp630:
mov rax, [rdi]
mov rcx, [rsi]
mov eax, [rax+4]
mov ecx, [rcx+4]
sub eax, ecx
ret

# scheduleCourse(rdi = courses, esi = n, rdx = colSize) -> eax
scheduleCourse:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
mov r13d, esi
mov edx, 8
lea rcx, [rip+cmp630]
call qsort@PLT
lea r14, [rip+heap630]
xor r15d, r15d  # 堆大小
xor ebp, ebp  # 已用时间
xor ebx, ebx
L_scheduleCourse__i:
cmp ebx, r13d
jge L_scheduleCourse__done
mov rax, [r12+rbx*8]
mov r8d, [rax]  # 课程时长
mov r9d, [rax+4]  # 截止日
mov [rsp+8], r9d
add ebp, r8d
# 入堆（最大堆）
mov ecx, r15d
inc r15d
L_scheduleCourse__pup:
cmp ecx, 0
jle L_scheduleCourse__pins
mov eax, ecx
dec eax
shr eax, 1
mov edx, [r14+rax*4]
cmp edx, r8d
jge L_scheduleCourse__pins
mov [r14+rcx*4], edx
mov ecx, eax
jmp L_scheduleCourse__pup
L_scheduleCourse__pins:
mov [r14+rcx*4], r8d
# 超期则弹出最长课程
L_scheduleCourse__wchk:
cmp ebp, [rsp+8]
jle L_scheduleCourse__inext
mov eax, [r14]
dec r15d
mov edx, [r14+r15*4]
xor ecx, ecx
L_scheduleCourse__ploop:
mov r8d, ecx
shl r8d, 1
inc r8d
cmp r8d, r15d
jge L_scheduleCourse__pend
mov r9d, r8d
inc r9d
cmp r9d, r15d
jge L_scheduleCourse__onlyl
mov r10d, [r14+r9*4]
cmp r10d, [r14+r8*4]
jle L_scheduleCourse__onlyl
mov r8d, r9d
L_scheduleCourse__onlyl:
mov r11d, [r14+r8*4]
cmp r11d, edx
jle L_scheduleCourse__pend
mov [r14+rcx*4], r11d
mov ecx, r8d
jmp L_scheduleCourse__ploop
L_scheduleCourse__pend:
mov [r14+rcx*4], edx
sub ebp, eax
jmp L_scheduleCourse__wchk
L_scheduleCourse__inext:
inc ebx
jmp L_scheduleCourse__i
L_scheduleCourse__done:
mov eax, r15d
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

