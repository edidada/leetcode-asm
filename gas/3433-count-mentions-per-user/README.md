# 3433. Count Mentions per User（GAS 版）

[LeetCode](https://leetcode.com/problems/count-mentions-per-user/)

## 思路

每个事件字符串格式为 `"<TYPE> <time> <data>"`。

先按时间升序排序；时间相同时，`OFFLINE` 必须排在 `MESSAGE` 之前。用 `offlineUntil[i]` 记录用户 `i` 的自动上线时间：`OFFLINE` 使其在 `time + 60` 之前保持离线。

处理 `MESSAGE`：

- `ALL`：所有用户计数加一。
- `HERE`：仅当前在线用户计数加一。
- 否则按空格切分 `id<number>`，每出现一次就计数一次，显式提及即使用户离线也计入。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(eventsSize^2 + eventsSize * numberOfUsers)
- 空间：O(eventsSize + numberOfUsers)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
