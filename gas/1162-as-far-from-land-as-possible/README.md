# 1162. As Far From Land as Possible（GAS 版）

[LeetCode](https://leetcode.com/problems/as-far-from-land-as-possible/)

## 思路

多源 BFS：把所有陆地当作第 0 层同时入队，`dist[陆地] = 0`，然后按层向四个方向扩散，水格第一次被访问时的层数就是它到最近陆地的距离。

遍历所有水格取最大距离即可；如果全是陆地或全是水，返回 `-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。