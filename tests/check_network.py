"""Check the paired-cut formula against an independent integral flow algorithm."""

from collections import deque
from itertools import combinations, product
from random import Random


def max_flow(capacity):
    """Edmonds-Karp with antiparallel capacities represented by net flows."""
    n = len(capacity)
    residual = [row[:] for row in capacity]
    value = 0
    while True:
        parent = {0: None}
        queue = deque([0])
        while queue and n-1 not in parent:
            u = queue.popleft()
            for v, room in enumerate(residual[u]):
                if room > 0 and v not in parent:
                    parent[v] = u
                    queue.append(v)
        if n-1 not in parent:
            return value, residual
        path = []
        v = n-1
        while v:
            u = parent[v]
            path.append((u, v))
            v = u
        step = min(residual[u][v] for u, v in path)
        value += step
        for u, v in path:
            residual[u][v] -= step
            residual[v][u] += step


def reachable(matrix, start):
    found = {start}
    todo = [start]
    while todo:
        u = todo.pop()
        for v, weight in enumerate(matrix[u]):
            if weight > 0 and v not in found:
                todo.append(v)
                found.add(v)
    return found


def verify(n, edges, side_budgets):
    vertices = set(range(n))
    source, sink = 0, n-1
    cap = [[0]*n for _ in vertices]
    for (u, v), w in edges.items():
        cap[u][v] = cap[v][u] = w
    base, residual = max_flow(cap)
    left = reachable(residual, source)
    right = reachable(list(zip(*residual)), sink)
    assert left.isdisjoint(right)

    def cut(shore):
        return sum(w for (u, v), w in edges.items() if (u in shore) != (v in shore))

    shores = [{source} | {i+1 for i, b in enumerate(bits) if b}
              for bits in product([0, 1], repeat=n-2)]
    costs = {frozenset(s): cut(s) for s in shores}
    assert min(costs.values()) == base
    minima = [s for s in shores if costs[frozenset(s)] == base]
    assert left == set.intersection(*minima)
    assert right == vertices - set.union(*minima)
    common = any(all((u in s) != (v in s) for s in minima)
                 for u, v in side_budgets)

    # Enumerate all three-laboratory partitions, independently of the flow.
    best = None
    for labels in product([0, 1, 2], repeat=n-2):
        lab = (0,) + labels + (2,)
        s = frozenset(i for i in vertices if lab[i] == 0)
        outside_t = frozenset(i for i in vertices if lab[i] != 2)
        charge = sum(b for (u, v), b in side_budgets.items() if abs(lab[u]-lab[v]) == 2)
        score = costs[s] + costs[outside_t] + 2*charge - 2*base
        best = score if best is None else min(best, score)

    aux = [[0]*n for _ in vertices]
    for shore in [left, right]:
        for u in shore:
            for v in shore:
                aux[u][v] = residual[u][v]
    for u in left:
        for v in right:
            aux[u][v] = 2 * side_budgets.get(tuple(sorted((u, v))), 0)
    extra, remaining = max_flow(aux)
    assert extra == best and (extra > 0) == common

    # Restore the original flow and add only the internal residual changes.
    # Half of the new crossing flow can always be carried by the PPT supply.
    ordinary = [[cap[u][v] - residual[u][v] for v in vertices] for u in vertices]
    demand = [0]*n
    for u in left:
        for v in right:
            x = aux[u][v] - remaining[u][v]
            assert 0 <= x <= aux[u][v]
            demand[u] += x
            demand[v] -= x
    for shore in [left, right]:
        for u in shore:
            for v in shore:
                ordinary[u][v] += aux[u][v] - remaining[u][v]
    for u in vertices:
        assert all(abs(ordinary[u][v]) <= cap[u][v] for v in vertices)
        net = (base + extra) * ((u == source) - (u == sink))
        assert sum(ordinary[u]) == net - demand[u]
    return base, extra


if __name__ == '__main__':
    pairs = list(combinations(range(4), 2))
    count = 0
    for capacities in product(range(3), repeat=len(pairs)):
        graph = dict(zip(pairs, capacities))
        for flags in product([0, 1], repeat=len(pairs)):
            verify(4, graph, {e: 1 for e, active in zip(pairs, flags) if active})
            count += 1
    print(f'Exhaustive four-vertex cases: {count}')
    rng = Random(20261203)
    for _ in range(400):
        size = rng.randint(5, 8)
        pairs = list(combinations(range(size), 2))
        graph = {e: rng.randrange(7) for e in pairs}
        budgets = {e: rng.randint(1, 5) for e in pairs if rng.random() < 0.35}
        verify(size, graph, budgets)
    print('Seeded weighted cases on five to eight vertices: 400')
    assert verify(3, {(0, 1): 6, (1, 2): 6}, {(0, 1): 50, (1, 2): 50}) == (6, 0)
    assert verify(3, {(0, 1): 6, (1, 2): 9}, {(0, 1): 50}) == (6, 3)
    assert verify(3, {(0, 1): 6, (1, 2): 9}, {(1, 2): 50}) == (6, 0)
    print('All network diagnostics passed.')
