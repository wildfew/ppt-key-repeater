"""Deterministic numerical diagnostics for the PPT key repeater paper.

Run with Python 3 and NumPy. These finite-matrix checks exercise conventions
and example protocols. They do not prove the universal inequalities.
"""

import numpy as np


TOL = 2e-11
RNG = np.random.default_rng(20261129)


def complex_normal(shape):
    return RNG.standard_normal(shape) + 1j * RNG.standard_normal(shape)


def unit_vector(vector):
    return vector / np.linalg.norm(vector)


def projector(v):
    return np.outer(v, v.conj())


def unitary(dimension):
    return np.linalg.qr(complex_normal((dimension, dimension)))[0]


def contraction(rows, columns):
    matrix = complex_normal((rows, columns))
    return 0.83 * matrix / np.linalg.norm(matrix, ord=2)


def check(a, b, description):
    error = np.max(np.abs(a - b))
    if not np.isfinite(error) or error > TOL:
        raise AssertionError(f'{description}: maximum error {error}')
    return float(error)


def partial_transpose_input(density, d_in, d_out):
    tensor = density.reshape(d_in, d_out, d_in, d_out)
    return tensor.transpose(2, 1, 0, 3).reshape(density.shape)


def link_states():
    # The rank-four state is the normalized complement of the Tiles UPB.
    e0, e1, e2 = np.eye(3)
    s = e0 + e1 + e2
    product_rays = [(e0, e0 - e1), (e0 - e1, e2), (e2, e1 - e2),
                    (e1 - e2, e0), (s, s)]
    orthogonal = np.stack([unit_vector(np.kron(x, y)) for x, y in product_rays])
    check(orthogonal @ orthogonal.T, np.eye(5), 'Tiles orthogonality')
    tiles = (np.eye(9) - orthogonal.T @ orthogonal) / 4
    rotate = np.kron(unitary(3), unitary(3))
    alpha = rotate @ tiles @ rotate.conj().T

    # The other leg is a rectangular, complex, nonuniform separable state.
    beta = np.zeros((8, 8), dtype=complex)
    for w in [1, 2, 3, 7, 11, 13, 17, 19, 23]:
        product = np.kron(unit_vector(complex_normal(2)), unit_vector(complex_normal(4)))
        beta += w * projector(product)
    beta /= np.trace(beta)

    for state, d_in, d_out in [(alpha, 3, 3), (beta, 2, 4)]:
        check(np.trace(state), 1.0, 'link normalization')
        assert np.min(np.linalg.eigvalsh(state)) >= -TOL
        transposed = partial_transpose_input(state, d_in, d_out)
        assert np.min(np.linalg.eigvalsh(transposed)) >= -TOL
        assert np.linalg.norm(state - transposed) > 0.01
    return alpha, beta


def kraus_from_choi(choi, d_in, d_out):
    values, vectors = np.linalg.eigh(choi)
    return [np.sqrt(eigenvalue) * vectors[:, i].reshape(d_in, d_out).T
            for i, eigenvalue in enumerate(values) if eigenvalue > 1e-14]


def direct_branch(alpha, beta, left, middle, right):
    # Input leg orders are C,A and D,B. Product Kraus order is A,CD,B.
    a_in, b_in = left.shape[1], right.shape[1]
    dims = (len(alpha)//a_in, a_in, len(beta)//b_in, b_in)
    joint = np.kron(alpha, beta)
    input_tensor = joint.reshape(dims + dims)
    protocol_input = input_tensor.transpose(1, 0, 2, 3, 5, 4, 6, 7).reshape(joint.shape)
    product_kraus = np.kron(np.kron(left, middle), right)
    filtered = product_kraus @ protocol_input @ product_kraus.conj().T
    a, c, b = left.shape[0], middle.shape[0], right.shape[0]
    tensor = filtered.reshape(a, c, b, a, c, b)
    return np.trace(tensor, axis1=1, axis2=4).reshape(a*b, a*b)


def represented_output(effect_as_input, represented_kraus):
    output_dim = represented_kraus[0].shape[0]
    out = np.zeros((output_dim, output_dim), dtype=complex)
    for matrix in represented_kraus:
        out += matrix @ effect_as_input @ matrix.conj().T
    return out


def key_blocks_and_test(state):
    # Local basis order: K_A,S_A,K_B,S_B. Key dimension 3, shield 2x2.
    m, a, b = 3, 2, 2
    shield_size = a*b
    embedding = np.zeros((state.shape[0], shield_size), dtype=complex)
    probabilities = np.zeros((m, m))
    matched = []
    coordinates = np.arange(state.shape[0]).reshape(m, a, m, b)
    for i in range(m):
        rows = coordinates[i, :, i, :].reshape(-1)
        matched.append(rows)
        embedding[rows, :] = unitary(shield_size) / np.sqrt(m)
        for j in range(m):
            selected = coordinates[i, :, j, :].reshape(-1)
            probabilities[i, j] = np.trace(state[np.ix_(selected, selected)]).real
    check(np.sum(probabilities), 1.0, 'sum of key probabilities')
    check(embedding.conj().T @ embedding, np.eye(shield_size), 'twisted isometry')
    test = embedding @ embedding.conj().T
    check(test @ test, test, 'privacy-test projector')
    reference_private = embedding @ np.diag([0.1, 0.1, 0.2, 0.6]) @ embedding.conj().T
    check(np.trace(test @ reference_private), 1.0, 'acceptance of target private state')

    for i in range(m):
        for j in range(i):
            block = state[np.ix_(matched[i], matched[j])]
            norm = np.linalg.svd(block, compute_uv=False).sum()
            p = probabilities
            bound = (p[i, i]*p[j, j]*p[i, j]*p[j, i])**0.25
            assert norm <= bound + TOL
    test_acceptance = np.trace(test @ state).real
    assert 0 <= test_acceptance <= (1+np.sqrt(m))/(2*m) + TOL
    return test_acceptance


def test_repeater():
    alpha, beta = link_states()
    left, right = contraction(6, 3), contraction(6, 4)
    represented_kraus = [np.kron(left @ a, right @ b)
                         for a in kraus_from_choi(alpha, 3, 3)
                         for b in kraus_from_choi(beta, 2, 4)]
    accepted_sum = np.zeros((36, 36), dtype=complex)
    for rank in [1, 3]:
        middle = contraction(rank, 6)
        if rank == 1:
            assert np.linalg.matrix_rank(middle.reshape(3, 2)) == 2
        effect = middle.conj().T @ middle
        assert np.linalg.matrix_rank(effect) == rank
        direct = direct_branch(alpha, beta, left, middle, right)
        represented = represented_output(effect.T, represented_kraus)
        err = check(direct, represented, 'input-first Choi contraction')
        wrong = represented_output(effect, represented_kraus)
        # The complex data distinguish transpose from no transpose.
        assert np.linalg.norm(wrong - direct) > 1e-6
        probability = float(np.trace(direct).real)
        assert 0 < probability < 1
        acceptance = key_blocks_and_test(direct / probability)
        accepted_sum += direct / 2  # valid instrument, fair public branch selection
        print(f'middle rank {rank}: contraction error {err:.2e}, branch mass '
              f'{probability:.8f}, privacy-test acceptance {acceptance:.8f}')
    acceptance = key_blocks_and_test(accepted_sum / np.trace(accepted_sum))
    print(f'coarse-grained accepted branches: privacy-test acceptance {acceptance:.8f}')


def test_postselected_teleportation():
    # An arbitrary rectangular channel with a 3-dimensional input, a 2-dimensional
    # output and a reference entangled with the complex input tests transposes.
    r, d, b, env = 2, 3, 2, 4
    isometry = np.linalg.qr(complex_normal((b*env, d)))[0]
    kraus = isometry.reshape(env, b, d)
    check(sum(k.conj().T @ k for k in kraus), np.eye(d), 'trace preservation')
    normalized_choi = sum(projector(k.T.reshape(-1)) for k in kraus) / d
    probe = projector(unit_vector(complex_normal(r*d)))
    assert np.min(np.linalg.eigvalsh(partial_transpose_input(probe, r, d))) < -0.05
    bell = np.eye(d).reshape(-1) / np.sqrt(d)
    success = np.kron(np.kron(np.eye(r), bell.conj()[None, :]), np.eye(b))
    simulated = success @ np.kron(probe, normalized_choi) @ success.conj().T
    expected = np.zeros((r*b, r*b), dtype=complex)
    for k in kraus:
        full = np.kron(np.eye(r), k)
        expected += full @ probe @ full.conj().T
    err = check(simulated, expected / d**2, 'postselected channel simulation')
    check(np.trace(simulated), 1/d**2, 'postselection probability')
    print(f'normalized Choi teleportation: success 1/{d**2}, error {err:.2e}')


def majorant(state, center, endpoint, extra):
    pt = partial_transpose_input(state, center, endpoint)
    values, vectors = np.linalg.eigh(pt)
    assert values[0] < -1e-5
    y = (vectors * abs(values)) @ vectors.conj().T
    if extra:
        # Test a signed comparison input even if |rho^Gamma|^Gamma is positive.
        y += 3 * projector(unit_vector(np.eye(center, endpoint).reshape(-1)))
    for sign in [-1, 1]:
        assert np.linalg.eigvalsh(y + sign * pt).min() >= -TOL
    return partial_transpose_input(y, center, endpoint)


def test_weighted_branches():
    # Two distinct NPT links with different center dimensions. Each endpoint
    # contains a key bit and a shield qubit. The center measures a complex basis.
    def state(n):
        x = complex_normal((n, 3))
        return (x @ x.conj().T) / np.linalg.norm(x)**2

    alpha, beta = state(8), state(12)
    center = unitary(6)
    for extra in [False, True]:
        a_proxy = majorant(alpha, 2, 4, extra)
        b_proxy = majorant(beta, 3, 4, extra)
        if extra:
            assert np.linalg.eigvalsh(a_proxy).min() < -0.1
        totals = np.zeros(2)
        z_sum = 0.0
        for row in center:
            left, right = unitary(4), unitary(4)
            def branch(a, b):
                return direct_branch(a, b, left, row[None, :], right).reshape(
                    2, 2, 2, 2, 2, 2, 2, 2)

            actual = branch(alpha, beta)
            def weights(a, b):
                return np.einsum('iajbiajb->ij', branch(a, b)).real

            l, r = weights(a_proxy, beta), weights(alpha, b_proxy)
            assert min(l.min(), r.min()) >= -TOL
            totals += [l.sum(), r.sum()]
            for i in range(2):
                for j in range(2):
                    block = actual[i, :, i, :, j, :, j, :].reshape(4, 4)
                    z = np.linalg.svd(block, compute_uv=False).sum()
                    bound = (l[i, j]*l[j, i]*r[i, j]*r[j, i])**0.25
                    assert z <= bound + TOL
                    z_sum += z
        check(totals, [np.trace(a_proxy), np.trace(b_proxy)], 'mixed totals')
        assert z_sum <= np.sqrt(totals.prod()) + TOL
        print(f'NPT mixed totals {totals}, signed stress case {extra}, block sum {z_sum:.8f}')


def test_swap_and_sharpness():
    for d in [2, 3, 5, 8]:
        swap = np.eye(d*d).reshape(d, d, d, d).transpose(1, 0, 2, 3).reshape(d*d, d*d)
        eye = np.eye(d*d)
        matched = np.block([[eye, swap], [swap, eye]]) / (2*d*d)
        assert np.linalg.eigvalsh(matched).min() >= -TOL
        crossed = partial_transpose_input(swap, d, d) / (2*d*d)
        trace_norm = 1 + 2 * np.linalg.svd(crossed, compute_uv=False).sum()
        check(trace_norm, 1 + 1/d, 'SWAP partial transpose')
        equal = np.arange(d)*(d+1)
        bell = projector(np.ones(2)/np.sqrt(2))
        success = sum(matched[np.ix_([i, i+d*d], [i, i+d*d])] for i in equal)
        check(success, bell/d, 'heralded SWAP ebit')
    for d in [2, 3]:
        phi = projector(np.eye(d).reshape(-1)/np.sqrt(d))
        total = 0.0
        for a in range(d):
            for b in range(d):
                u = np.roll(np.eye(d), a, axis=0) @ np.diag(
                    np.exp(2j*np.pi*b*np.arange(d)/d))
                row = u.conj().reshape(1, -1)/np.sqrt(d)
                out = direct_branch(phi, phi, u.T, row, np.eye(d))
                check(out, phi/d**2, 'corrected Bell branch')
                total += np.trace(out @ phi).real
        check(total, 1.0, 'saturation for equal Bell links')
    print('SWAP heralding and partial transpose d=2,3,5,8. Bell saturation d=2,3.')


if __name__ == '__main__':
    test_repeater()
    test_postselected_teleportation()
    test_weighted_branches()
    test_swap_and_sharpness()
    print('All finite-matrix diagnostics passed.')
