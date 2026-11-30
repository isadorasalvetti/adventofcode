

def parse_pairs(input):
    point_pairs = []
    with open(input) as f:
        for line in f:
            a, b = line.split(",")
            point_pairs.append((int(a), int(b)))
    point_pairs.append(point_pairs[0])
    return point_pairs

def in_line(point, figure_points):
    for i, p1 in enumerate(figure_points[:-1]):
        p2 = figure_points[i + 1]
        if p1[1] == p2[1]:
            xs = sorted([p1[0], p2[0]])
            if xs[0] <= point[0] <= xs[1] and p1[1] == point[1]:
                return True
        ys = sorted([p1[1], p2[1]])
        if ys[0] <= point[1] <= ys[1] and p1[0] == point[0]:
            return True
    return False

def in_figure(point, figure_points, in_line_res = True):
    inside = False

    for i, p1 in enumerate(figure_points[:-1]):
        p2 = figure_points[i + 1]

        if in_line(p1, figure_points): return True;
        if in_line(p2, figure_points): return True;

        if p1[1] == p2[1]:
            continue
        ys = sorted([p1[1], p2[1]])
        if ys[0] <= point[1] < ys[1] and point[0] > p1[0]:
            #print(point, p1, p2, ys)
            inside = not inside
    return inside

def has_lines_inside(bigger_square_points, figure_points, debug):
    for i, p1 in enumerate(figure_points[:-1]):
        p2 = figure_points[i + 1]

        if in_line(p1, bigger_square_points): continue;
        if in_line(p2, bigger_square_points): continue;

        p1_in_fig = in_figure(p1, bigger_square_points)
        p2_in_fig = in_figure(p2, bigger_square_points)

        if p1_in_fig + p2_in_fig == 1:
            if debug: print("Failed on", bigger_square_points, p1, p1_in_fig, p2, p2_in_fig)
            return True
    return False

def overlaps_that_shit(square, sussy):
    max_sx = max([p[0] for p in sussy])
    max_sy = max([p[1] for p in sussy])
    min_sx = min([p[0] for p in sussy])
    min_sy = min([p[1] for p in sussy])

    max_qx = max([p[0] for p in square])
    max_qy = max([p[1] for p in square])
    min_qx = min([p[0] for p in square])
    min_qy = min([p[1] for p in square])

    # top above sussy, but bottom bellow
    print("testing", square, max_qy, min_qy, max_sy, min_sy)
    if max_qy >= min_sy and min_qy >= max_sy: return True
    if min_qy <= max_sx and max_qy <= min_sy: return True

    return False


def sus(pairs):
    sussy = set()
    for i, p1 in enumerate(pairs[:-1]):
        p2 = pairs[i + 1]
        if abs(p1[0] - p2[0]) > 10000:
            sussy.add(p1)
            sussy.add(p2)
        if abs(p1[1] - p2[1]) > 10000:
            sussy.add(p1)
            sussy.add(p2)
    return sussy

def main():
    pairs = parse_pairs("input.txt")
    sussy = sus(pairs)
    print(sussy)

    best_square = 100000
    for p1 in sussy:
        for p2 in pairs:
            if p2 in sussy: continue;

            c2 = p1[0], p2[1]
            c4 = p2[0], p1[1]

            # Inner coords
            max_x = max(p1[0], p2[0])
            min_x = min(p1[0], p2[0])

            max_y = max(p1[1], p2[1])
            min_y = min(p1[1], p2[1])
            inner_square=((max_x, max_y), (max_x, min_y), (min_x, min_y), (min_x, max_y))
            square=(p1, c2, p2, c4)

            area = (abs(p1[0] - p2[0])+1) * (abs(p1[1] - p2[1])+1)
            if area > best_square:
                if not in_line(c2, pairs) and in_line(c4, pairs): continue
                if not (in_figure(c2, pairs) and in_figure(c4, pairs)): continue
                if has_lines_inside(inner_square, pairs, area == 1624057680): continue
                best_square = area
    print(best_square)

if __name__ == "__main__":
    main()
