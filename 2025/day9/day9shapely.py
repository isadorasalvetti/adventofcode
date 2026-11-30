
import shapely
from shapely.geometry import Polygon, box

def parse_pairs(input):
    point_pairs = []
    with open(input) as f:
        for line in f:
            a, b = line.split(",")
            point_pairs.append((int(a), int(b)))
    point_pairs.append(point_pairs[0])
    return point_pairs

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
    figure = shapely.geometry.Polygon(pairs)

    best_square = 100000
    for p1 in sussy:
        for p2 in pairs:
            if p2 in sussy: continue;
            area = (abs(p1[0] - p2[0])+1) * (abs(p1[1] - p2[1])+1)
            if area > best_square:
                max_x = max(p1[0], p2[0])
                min_x = min(p1[0], p2[0])
                max_y = max(p1[1], p2[1])
                min_y = min(p1[1], p2[1])

                box = shapely.box(min_x, min_y, max_x, max_y)
                if figure.contains(box):
                    best_square = area


    print(best_square)


if __name__ == "__main__":
    main()