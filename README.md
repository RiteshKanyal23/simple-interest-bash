# Simple Interest Calculator (Bash)

A small Bash script, `simple-interest.sh`, that computes simple interest from user input.

## Formula

```
SI     = (Principal × Rate × Time) / 100
Amount = Principal + SI
```

## Input fields

The script interactively prompts for:

- **Principal** — the initial amount (non-negative number)
- **Rate of interest** — annual rate in percent (non-negative number)
- **Time period** — duration in years (non-negative number)

## Usage

```bash
git clone https://github.com/RiteshKanyal23/simple-interest-bash.git
cd simple-interest-bash
chmod +x simple-interest.sh
./simple-interest.sh
```

Example session:

```
Enter the principal amount: 1000
Enter the rate of interest (in %): 5
Enter the time period (in years): 3
--------------------------------------
Principal:        1000
Rate of interest: 5%
Time period:      3 year(s)
--------------------------------------
Simple Interest:  150.00
Total Amount:     1150.00
======================================
```

The script validates that all three inputs are non-negative numbers and uses `awk` for floating-point arithmetic, so no additional packages (such as `bc`) are required.
