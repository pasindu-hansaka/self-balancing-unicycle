# Self-Balancing Unicycle Model

A MATLAB/Simulink model of a self-balancing unicycle, implementing a PD controller to stabilize the system around an upright equilibrium.

## Repository Contents

| File | Description |
|------|-------------|
| `model.slx` | Simulink block diagram of the unicycle system |
| `Simple_model.m` | MATLAB script defining system parameters and controller gains |

## System Description

The unicycle is modelled as two rigid bodies:

- **Wheel** — rolls on the ground, driven by the control torque
- **Flywheel** — a small internal spinning mass used as a reaction wheel for balance

The system is described by a single generalised coordinate **θ** (the lean angle of the unicycle from vertical). Control is applied via torque at the flywheel.

### Physical Parameters

| Parameter | Symbol | Value | Unit |
|-----------|--------|-------|------|
| Wheel mass | m₁ | 1.5 | kg |
| Flywheel mass | m₂ | 0.5 | kg |
| Wheel radius | R₁ | 0.15 | m |
| Centre-to-centre height | h | 0.3 | m |
| Flywheel radius | R₂ | 0.01 | m |

### Derived System Quantities

The equations of motion are parameterised by an effective inertia and a gravitational coupling term:

```
I₂     = m₂ · R₂² / 2
M_eff  = m₁·R₁² + m₂·(R₁ + h)² + I₂
K      = m₁·R₁ + m₂·(R₁ + h)
```

## Controller

A **PD controller** (with optional integral action) is used to regulate the lean angle θ to zero.

| Gain | Symbol | Value |
|------|--------|-------|
| Proportional | Kp | 2.12 |
| Derivative | Kd | 5.0 |
| Integral | KI | 0 (disabled) |

Derivative filtering is applied to limit noise amplification:

```
T_d = Kd / Kp
T_f = T_d / 5
```

### Initial Conditions

The simulation starts with the unicycle leaning at **30°** from vertical with zero angular velocity.

## Getting Started

### Requirements

- MATLAB R2020b or later
- Simulink

### Running the Model

1. Open MATLAB and navigate to the project folder.
2. Run the parameter script to load all variables into the workspace:
   ```matlab
   run('Simple_model.m')
   ```
3. Open and run the Simulink model:
   ```matlab
   open('model.slx')
   sim('model')
   ```

## Tuning the Controller

The gains in `Simple_model.m` can be adjusted to explore different response characteristics:

- **Kp** — controls how aggressively the system responds to lean angle error; increase for a stiffer response
- **Kd** — provides damping; increase to reduce oscillation
- **KI** — integral gain (currently disabled); can be enabled to eliminate steady-state error

## License

This project is provided for educational purposes.
