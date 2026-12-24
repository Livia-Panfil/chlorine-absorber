# Emergency chlorine absorber

If chlorine leaks in a plant, the contaminated air has to be cleaned before it reaches the atmosphere. This project designs a column that does this by washing the gas with sodium hydroxide solution, together with its tanks, cooling and control system.

*University project with Damini Deepak Sonawane, Niurka Gonçalves Patricio and Sebastián Guillermo Vásquez Lecaros. Tools: Excel, MATLAB, Aspen Plus.*

![3D animation of the chlorine absorber: gas cleaning, solution tanks and the emergency switch to the fresh tank](chlorine-absorber.gif)

*Animation of the plant: gas cleaning, the solution tanks, and the switch to the fresh tank in an emergency.*

## The task

Handle an emergency release of 2,500 kg/h of chlorine for half an hour, and leave no more than 3 mg/Nm³ in the cleaned gas.

## Approach

- Sized the column for the worst case: the largest leak at the moment when the washing solution is almost used up.
- Calculated how much the solution heats up and how much cooling it needs.
- Repeated the height calculation in MATLAB with changed input data, to see how uncertainty affects the design.
- Prepared the piping and instrumentation diagram (P&ID) and an operating protocol.

## Results

| | Calculated | Final design |
|---|---|---|
| Column diameter | 1.28 m | 1.3 m |
| Packed height | 1.79 m | 2.3 m |

- **One input dominates the uncertainty:** the rate at which chlorine moves through the gas. If it is 20% lower than expected, the column has to be 22% taller. The other inputs change the height by less than 4%.
- **The final height covers the worst combination tested**, which needs 2.24 m.
- **Two identical tanks** take turns, so fresh solution is ready when an emergency starts. Each one can handle two full releases.

![Piping and instrumentation diagram](pid.png)

![Chlorine content along the column](height-profile.png)

## Files

- [Full report](report.pdf)
- [Operating protocol](operating-protocol.pdf)
- [MATLAB sensitivity analysis](chlorine_sensitivity.m)

## Running the code

Run `chlorine_sensitivity.m` in MATLAB. It prints the packed height for the design case and 12 changed cases. The input profiles were calculated in Excel and are written into the script.

This is a student design exercise, not a reviewed safety design.
