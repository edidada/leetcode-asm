# 406. Queue Reconstruction by Height

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：按身高降序、同身高按 k 升序排序；随后依次把每个人插入到当前队列的第 k 个位置（插入排序式搬移）。
- 复杂度：时间 O(n²)，空间 O(n)。

## 测试

- LeetCode 两个官方样例，逐人校验身高与 k。