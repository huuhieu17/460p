
from pathlib import Path
import re

OUTPUT = "T460p-ACPI-Report.txt"

TARGET_DEVICES = {
    "GPU": [
        "IGPU", "GFX0", "DGPU", "PEGP", "PEG0",
        "PEG1", "PEG2"
    ],
    "AUDIO": ["HDEF", "HDAS", "AZAL"],
    "USB": ["XHC", "XHCI", "EHC1", "EHC2"],
    "INPUT": [
        "TPAD", "TPD0", "ETPD", "PS2K",
        "I2C1", "I2C2", "RMI"
    ],
    "POWER": [
        "EC", "EC0", "EC1", "H_EC",
        "BAT0", "BAT1", "LID0", "AC"
    ],
}

KEYWORDS = [
    "_STA", "_DSM", "_PS0", "_PS3",
    "_PR0", "_PR3", "_CRS", "_ADR",
    "_HID", "_CID", "_UID", "_BIF",
    "_BIX", "_BST", "HGON", "HGOF",
    "DGCX", "RPCX", "PNP0C09",
    "PNP0C0A", "PNP0C0D", "PNP0C0E"
]

def clean(line):
    line = re.sub(r'//.*', '', line)
    line = re.sub(r'"(?:\\.|[^"\\])*"', '""', line)
    return line

def get_block(lines, start):
    depth = 0
    opened = False

    for i in range(start, len(lines)):
        line = clean(lines[i])
        depth += line.count("{") - line.count("}")

        if "{" in line:
            opened = True

        if opened and depth <= 0:
            return i

    return min(start + 250, len(lines) - 1)

def main():
    folder = Path.cwd()
    files = sorted(folder.glob("*.dsl"))

    if not files:
        print("No DSL files found.")
        input("Enter to exit...")
        return

    report = []

    for file in files:
        lines = file.read_text(
            encoding="utf-8-sig",
            errors="replace"
        ).splitlines()

        report += [
            "\n" + "=" * 65,
            f"FILE: {file.name}",
            f"TOTAL LINES: {len(lines)}",
            "=" * 65,
            "\n[ACPI HEADER]"
        ]

        report.extend(
            f"{i + 1}: {line}"
            for i, line in enumerate(lines[:25])
        )

        # Extract only explicitly named Device blocks.
        report.append("\n[DEVICE BLOCKS]")

        device_pattern = re.compile(
            r'^\s*Device\s*\(\s*([A-Za-z0-9_]+)\s*\)',
            re.IGNORECASE
        )

        extracted = set()

        for i, line in enumerate(lines):
            match = device_pattern.match(line)

            if not match:
                continue

            name = match.group(1).upper()

            for category, names in TARGET_DEVICES.items():
                if name not in names:
                    continue

                end = get_block(lines, i)
                key = (i, end)

                if key in extracted:
                    continue

                extracted.add(key)

                report.append(
                    f"\n--- {category}: Device ({name}) "
                    f"Lines {i + 1}-{end + 1} ---"
                )

                # Limit unusually large device blocks.
                for n in range(i, min(end + 1, i + 301)):
                    report.append(f"{n + 1}: {lines[n]}")

                if end - i >= 300:
                    report.append("[BLOCK TRUNCATED AT 300 LINES]")

        # Extract compact keyword context.
        report.append("\n[KEYWORD CONTEXT]")

        matched_lines = []

        for i, line in enumerate(lines):
            if any(
                re.search(
                    r'(?<![A-Z0-9_])' +
                    re.escape(keyword) +
                    r'(?![A-Z0-9_])',
                    line,
                    re.IGNORECASE
                )
                for keyword in KEYWORDS
            ):
                matched_lines.append(i)

        # Merge nearby line ranges.
        ranges = []

        for i in matched_lines:
            start = max(0, i - 5)
            end = min(len(lines) - 1, i + 5)

            if ranges and start <= ranges[-1][1] + 2:
                ranges[-1] = (
                    ranges[-1][0],
                    max(ranges[-1][1], end)
                )
            else:
                ranges.append((start, end))

        # Limit output per DSL file.
        count = 0

        for start, end in ranges:
            if count >= 250:
                report.append("[KEYWORD CONTEXT TRUNCATED]")
                break

            report.append(
                f"\n--- Lines {start + 1}-{end + 1} ---"
            )

            for n in range(start, end + 1):
                report.append(f"{n + 1}: {lines[n]}")
                count += 1

                if count >= 250:
                    break

    output = folder / OUTPUT
    output.write_text("\n".join(report), encoding="utf-8")

    print(f"\nGenerated: {output}")
    print(f"Size: {output.stat().st_size / 1024:.1f} KB")
    input("\nPress Enter to exit...")

if __name__ == "__main__":
    main()
