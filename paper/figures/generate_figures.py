"""Generate standalone SVG figures for the Simic Hermite-Hadamard paper.
Uses only the Python standard library (zero external dependencies).
"""
import math
import os

OUT = os.path.dirname(os.path.abspath(__file__))


def make_smooth_abs_svg():
    W, H = 700, 320
    pad_l, pad_r, pad_t, pad_b = 58, 24, 34, 46
    pw, ph = W - pad_l - pad_r, H - pad_t - pad_b

    # Left panel: f_eps(t) on [0, 1]
    lp_w = 290
    def lx(t): return pad_l + t * lp_w
    def ly(y): return pad_t + ph - (y / 0.65) * ph

    # Right panel: F_{f_eps}(0, 1) vs log10(eps)
    rp_x = pad_l + lp_w + 58
    rp_w = W - rp_x - pad_r
    def rx(le): return rp_x + ((le - (-3.0)) / 3.0) * rp_w
    def ry(f): return pad_t + ph - ((f - 0.16) / 0.10) * ph

    lines = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" font-family="system-ui, -apple-system, sans-serif">',
        '<rect width="100%" height="100%" fill="#ffffff"/>',
        # Left panel grid & axes
        f'<rect x="{pad_l}" y="{pad_t}" width="{lp_w}" height="{ph}" fill="#fafbfc" stroke="#d0d7de"/>',
        f'<text x="{pad_l + lp_w/2}" y="20" text-anchor="middle" font-size="12.5" font-weight="600" fill="#1f2328">Smoothed Family f&#949;(t) = &#8730;((t &#8722; 1/2)&#178; + &#949;&#178;)</text>',
        f'<text x="{pad_l + lp_w/2}" y="{H - 12}" text-anchor="middle" font-size="11" fill="#57606a">t &#8712; [0, 1]</text>',
        f'<text x="18" y="{pad_t + ph/2}" text-anchor="middle" font-size="11" fill="#57606a" transform="rotate(-90 18 {pad_t + ph/2})">f&#949;(t)</text>',
    ]
    for yt in [0.0, 0.2, 0.4, 0.6]:
        yy = ly(yt)
        lines.append(f'<line x1="{pad_l}" y1="{yy:.1f}" x2="{pad_l+lp_w}" y2="{yy:.1f}" stroke="#eaeef2"/>')
        lines.append(f'<text x="{pad_l-6}" y="{yy+4:.1f}" text-anchor="end" font-size="10" fill="#57606a">{yt:.1f}</text>')
    for xt in [0.0, 0.25, 0.5, 0.75, 1.0]:
        xx = lx(xt)
        lines.append(f'<text x="{xx:.1f}" y="{pad_t+ph+15}" text-anchor="middle" font-size="10" fill="#57606a">{xt:g}</text>')

    # Plot |t - 0.5| and f_eps
    specs = [(0.3, '#8250df', '&#949; = 0.3', ''), (0.12, '#0969da', '&#949; = 0.12', ''), (0.04, '#1a7f37', '&#949; = 0.04', ''), (0.0, '#1f2328', '|t &#8722; 1/2|', '4,3')]
    for eps, col, label, dash in specs:
        pts = []
        for i in range(121):
            t = i / 120.0
            y = math.sqrt((t - 0.5) ** 2 + eps ** 2)
            pts.append(f'{lx(t):.1f},{ly(y):.1f}')
        da = f' stroke-dasharray="{dash}"' if dash else ''
        lines.append(f'<polyline fill="none" stroke="{col}" stroke-width="2"{da} points="{" ".join(pts)}"/>')

    # Left legend
    for k, (eps, col, label, dash) in enumerate(specs):
        yy = pad_t + 16 + k * 15
        da = f' stroke-dasharray="{dash}"' if dash else ''
        lines.append(f'<line x1="{pad_l+10}" y1="{yy-3}" x2="{pad_l+26}" y2="{yy-3}" stroke="{col}" stroke-width="2"{da}/>')
        lines.append(f'<text x="{pad_l+30}" y="{yy}" font-size="9.5" fill="#1f2328">{label}</text>')

    # Right panel
    lines += [
        f'<rect x="{rp_x}" y="{pad_t}" width="{rp_w}" height="{ph}" fill="#fafbfc" stroke="#d0d7de"/>',
        f'<text x="{rp_x + rp_w/2}" y="20" text-anchor="middle" font-size="12.5" font-weight="600" fill="#1f2328">Ratio F(f&#949;) &#8594; 1/4 as &#949; &#8594; 0&#8314;</text>',
        f'<text x="{rp_x + rp_w/2}" y="{H - 12}" text-anchor="middle" font-size="11" fill="#57606a">log&#8321;&#8320;(&#949;)</text>',
    ]
    for yt, lbl in [(0.16667, '1/6'), (0.18128, '0.181'), (0.20, '0.20'), (0.22, '0.22'), (0.25, '1/4')]:
        yy = ry(yt)
        col = '#cf222e' if lbl == '1/4' else ('#bf8700' if lbl == '0.181' else '#eaeef2')
        dash = ' stroke-dasharray="4,3"' if lbl in ('1/4', '0.181', '1/6') else ''
        sw = '1.5' if lbl in ('1/4', '0.181') else '1'
        lines.append(f'<line x1="{rp_x}" y1="{yy:.1f}" x2="{rp_x+rp_w}" y2="{yy:.1f}" stroke="{col}" stroke-width="{sw}"{dash}/>')
        lines.append(f'<text x="{rp_x-5}" y="{yy+3.5:.1f}" text-anchor="end" font-size="9.5" fill="#57606a">{lbl}</text>')
    for le in [-3, -2, -1, 0]:
        xx = rx(le)
        lines.append(f'<text x="{xx:.1f}" y="{pad_t+ph+15}" text-anchor="middle" font-size="10" fill="#57606a">{le}</text>')

    pts = []
    for i in range(121):
        le = -3.0 + 3.0 * i / 120.0
        eps = 10.0 ** le
        int_f = 0.5 * math.sqrt(0.25 + eps ** 2) + (eps ** 2) * math.asinh(0.5 / eps)
        f0 = math.sqrt(0.25 + eps ** 2)
        F = (int_f - eps) / (2 * f0 - 2 * eps)
        pts.append(f'{rx(le):.1f},{ry(F):.1f}')
    lines.append(f'<polyline fill="none" stroke="#0969da" stroke-width="2.4" points="{" ".join(pts)}"/>')
    lines.append(f'<text x="{rx(-0.8):.1f}" y="{ry(0.25)+13:.1f}" font-size="9.5" fill="#cf222e" font-weight="600">Optimal &#945;* = 1/4</text>')
    lines.append(f'<text x="{rx(-1.35):.1f}" y="{ry(0.18128)-5:.1f}" font-size="9" fill="#9a6700">Simi&#263; (2018): 0.18128</text>')
    lines.append('</svg>')
    with open(os.path.join(OUT, 'smooth_abs_convergence.svg'), 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines))


def make_poly_svg():
    W, H = 640, 290
    pad_l, pad_r, pad_t, pad_b = 62, 26, 36, 46
    pw, ph = W - pad_l - pad_r, H - pad_t - pad_b

    ns = [0, 1, 2, 3, 4, 5, 10, 20, 40, 80]
    vals = []
    for n in ns:
        coeffs = [((-1) ** k) * math.comb(n, k) for k in range(n + 1)]
        f1 = sum(coeffs[k] / ((2 * k + 1) * (2 * k + 2)) for k in range(n + 1))
        avg = sum(coeffs[k] / ((2 * k + 1) * (2 * k + 2) * (2 * k + 3)) for k in range(n + 1))
        vals.append(avg / (2 * f1))

    def px(idx): return pad_l + (idx / (len(ns) - 1)) * pw
    def py(v): return pad_t + ph - ((v - 0.16) / 0.10) * ph

    lines = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" font-family="system-ui, -apple-system, sans-serif">',
        '<rect width="100%" height="100%" fill="#ffffff"/>',
        f'<rect x="{pad_l}" y="{pad_t}" width="{pw}" height="{ph}" fill="#fafbfc" stroke="#d0d7de"/>',
        f'<text x="{pad_l + pw/2}" y="22" text-anchor="middle" font-size="13" font-weight="600" fill="#1f2328">Polynomial Family p&#8345;&#8243;(u) = (1 &#8722; u&#178;)&#8319;: Ratio F(p&#8345;) vs. n</text>',
        f'<text x="{pad_l + pw/2}" y="{H - 12}" text-anchor="middle" font-size="11" fill="#57606a">n (polynomial degree = 2n + 2)</text>',
        f'<text x="18" y="{pad_t + ph/2}" text-anchor="middle" font-size="11" fill="#57606a" transform="rotate(-90 18 {pad_t + ph/2})">F(p&#8345;) on [&#8722;1, 1]</text>',
    ]
    for yt, lbl, col, dash in [
        (1/6, '1/6', '#57606a', '3,3'),
        (0.18128, '0.18128', '#bf8700', '5,3'),
        (0.20, '0.20', '#eaeef2', ''),
        (0.22, '0.22', '#eaeef2', ''),
        (0.25, '1/4', '#cf222e', '5,3'),
    ]:
        yy = py(yt)
        da = f' stroke-dasharray="{dash}"' if dash else ''
        lines.append(f'<line x1="{pad_l}" y1="{yy:.1f}" x2="{pad_l+pw}" y2="{yy:.1f}" stroke="{col}" stroke-width="1.3"{da}/>')
        lines.append(f'<text x="{pad_l-7}" y="{yy+3.5:.1f}" text-anchor="end" font-size="9.5" fill="#57606a">{lbl}</text>')

    pts = ' '.join(f'{px(i):.1f},{py(v):.1f}' for i, v in enumerate(vals))
    lines.append(f'<polyline fill="none" stroke="#1a7f37" stroke-width="2.2" points="{pts}"/>')
    for i, (n, v) in enumerate(zip(ns, vals)):
        xx, yy = px(i), py(v)
        c = '#cf222e' if n == 2 else '#1a7f37'
        lines.append(f'<circle cx="{xx:.1f}" cy="{yy:.1f}" r="4.2" fill="{c}" stroke="#ffffff" stroke-width="1"/>')
        lines.append(f'<text x="{xx:.1f}" y="{pad_t+ph+15}" text-anchor="middle" font-size="10" fill="#57606a">{n}</text>')
    # Annotate p_2 = 29/154
    lines.append(f'<text x="{px(2)+8:.1f}" y="{py(vals[2])-6:.1f}" font-size="9.5" fill="#cf222e" font-weight="600">n=2: 29/154 &#8776; 0.18831</text>')
    lines.append(f'<text x="{px(5):.1f}" y="{py(0.25)+13:.1f}" font-size="9.5" fill="#cf222e" font-weight="600">Asymptotic limit: &#945;* = 1/4</text>')
    lines.append(f'<text x="{px(6):.1f}" y="{py(0.18128)+13:.1f}" font-size="9" fill="#9a6700">Simi&#263; (2018) C&#179; example: 0.18128</text>')
    lines.append('</svg>')
    with open(os.path.join(OUT, 'polynomial_family.svg'), 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines))


if __name__ == '__main__':
    make_smooth_abs_svg()
    make_poly_svg()
    print('Generated SVGs in', OUT)
