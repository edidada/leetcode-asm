# 871. Minimum Number of Refueling Stops

按位置排序，维护一个大根堆存"已经路过且能到达的加油站油量"。油量不足到下一段时弹出最大油量加一次油；堆空仍到不了则返回 -1。

- 时间 O(n log n)，空间 O(n)。