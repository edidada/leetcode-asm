# 1583. Count Unhappy Friends（GAS 版）

[LeetCode](https://leetcode.com/problems/count-unhappy-friends/)

## 思路

先建两张表：

- `rank[x][u]`：`u` 在 `x` 的偏好列表中的位置；
- `partner[x]`：`x` 的配对对象。

然后对每个人 `x`，按偏好顺序遍历它比当前搭档 `y` 更喜欢的人 `u`：若 `u` 也更喜欢 `x`（`rank[u][x] < rank[u][partner[u]]`），则 `x` 不开心，直接结束对 `x` 的判断。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
