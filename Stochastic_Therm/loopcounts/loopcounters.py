import numpy as np
import matplotlib.pyplot as plt
from numba import njit



@njit
def gillespie(k, x0, T, N, tres):
    """
    gillespie Simulation of the Gillespie's algorithm

    Parameters
    ----------
    k : array(NxN)
        Transition rate matrix. (MUST be passed as a numpy array)
    x0 : int
        initial value of the jump process.[labelled from 0 to N-1]
    T: float
        total time of simulation.
    N: int
        number of states.
    tres: float
        time resolution for output
    """
    t = 0.0
    x = int(x0)
    
    # Calculate decimals once outside the loop
    decimals = int(-np.log10(tres))
    
    states = np.arange(N)
    
    # check if the rate matrix is valid, with column sums zero.
    col_sums = np.sum(k, axis=0)
    
    # Numba supports np.allclose and basic exceptions
    if not np.allclose(col_sums, 0.0):
        raise ValueError("Invalid rate matrix: column sums must be zero.")
    
    escape_rates = -np.diag(k)
    
    # Use two separate flat lists typed as floats for Numba compatibility
    tr_x = [float(x)]
    tr_t = [float(t)]
    
    while t < T:
        u = np.random.uniform(0.0, 1.0)
        
        # Use Python's built-in round() which plays very nicely with Numba
        dt = round(-np.log(u) / escape_rates[x], decimals)
        
        t += dt
        if t >= T:
            tr_x.append(float(x))
            tr_t.append(float(T))
            break
            
        krates = k[:, x].copy()
        krates[x] = 0.0
        p = krates / escape_rates[x]
        cumulative_probs = np.cumsum(p)
        
        r = np.random.random()
        
        idx = np.searchsorted(cumulative_probs, r)
        
        if idx >= len(states):
            idx = len(states) - 1
            
        x2 = states[idx]
        
        # Append as floats to maintain strict type homogeneity
        tr_x.append(float(x2))
        tr_t.append(float(t))
        
        x = int(x2)
        
    # Reconstruct the 2D array output safely
    # Pre-allocate the numpy array and populate it
    n_steps = len(tr_x)
    tr_array = np.zeros((n_steps, 2))
    
    for i in range(n_steps):
        tr_array[i, 0] = tr_x[i]
        tr_array[i, 1] = tr_t[i]
        
    return tr_array


def escapediag(Q):
    escape_rates = np.sum(Q, axis=0)
    np.fill_diagonal(Q, -escape_rates)
    return Q
@njit
def cw_cyclecounter(traj):
    states = traj[:,0]
    counter = 0
    i = 0
    while i < len(states) - 3:
        if states[i] == 0 and states[i+1] == 1 and states[i+2] == 2 and states[i+3] == 0:
            counter += 1
            i += 3
        else:
            i += 1
    return counter
@njit
def ccw_cyclecounter(traj):
    states = traj[:,0]
    counter = 0
    i = 0
    while i < len(states) - 3:
        if states[i] == 0 and states[i+1] == 2 and states[i+2] == 1 and states[i+3] == 0:
            counter += 1
            i += 3
        else:
            i += 1
    return counter

@njit
def continuous_trajectory(traj, tres):
    """
    Convert a discrete trajectory to a continuous one by interpolating between states.

    Parameters
    ----------
    traj : array(Mx2)
        Discrete trajectory with state and time.
    tres : float
        Time resolution for output.

    Returns
    -------
    continuous_traj : array(Kx2)
        Continuous trajectory with interpolated states and times.
    """
    t_start = traj[0, 1]
    t_end = traj[-1, 1]
    
    # Create a time grid with the specified resolution
    time_grid = np.arange(t_start, t_end + tres, tres)
    
    # Initialize the continuous trajectory array
    continuous_traj = np.zeros((len(time_grid), 2))
    
    # Fill in the continuous trajectory
    current_index = 0
    for i, t in enumerate(time_grid):
        while current_index < len(traj) - 1 and traj[current_index + 1, 1] < t:
            current_index += 1
        continuous_traj[i, 0] = traj[current_index, 0]
        continuous_traj[i, 1] = t
    
    return continuous_traj





#---- Problem Statement ----
# A three level system with states 0, 1, and 2. 
# All rates are equal to 1, except for a driven transition from 0 to 1 with rate k01 = p. 
# The equilibrium probabilities are given by [3/(2+p), (1+2*p)/(2+p), 1] (Unnormalized). 


p = 1


rate_matrix = np.array([[-p-1, 1 , 1],
                        [p, -2, 1],
                        [1, 1, -2]])



peq = np.asarray([3/(2+p), (1+2*p)/(2+p), 1])
peq = peq/sum(peq)


%%time
X0 = 0
T = 100
N = 3
tres = 0.01

T_ins = 25
trials = 100000
end_probs = np.zeros(trials)

cw_cyccount = np.zeros(trials)
ccw_cyccount = np.zeros(trials)
for i in range(trials):
    
    traj = gillespie(rate_matrix, X0, T, N, tres)
    end_probs[i] = traj[-1,0]
    truncated_traj = traj[traj[:,1] >T_ins]
    cw_cyccount[i] = cw_cyclecounter(truncated_traj)
    ccw_cyccount[i] = ccw_cyclecounter(truncated_traj)

