# 2558. Take Gifts From the Richest Pile

[LeetCode](https://leetcode.com/problems/take-gifts-from-the-richest-pile/)

## 思路

原地维护大顶堆，每次取走堆顶 `x`，并把它替换为 `floor(sqrt(x))`，再下沉。堆顶变成 1 时所有元素都是 1，可以直接提前结束。平方根用整数二分实现，全程不涉及浮点。

结果用 `long long` 维护总和：每次操作让总和减少 `old - new`。

## 复杂度

- 时间：O((n + k') log n)，其中 k' 为实际有效操作次数（很快收敛）
- 空间：O(1)（原地堆）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
