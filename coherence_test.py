import numpy as np

def coherence_test(signals, epsilon=0.5):
    uncertainties = 1 - np.max(signals, axis=1)
    query_mask = uncertainties > epsilon
    feedback_needed = np.sum(query_mask)
    accuracy = np.mean(np.argmax(signals, axis=1) == np.random.choice([0,1], p=[0.9,0.1]))
    itr = np.log2(signals.shape[1]) * accuracy * (60 / 10)
    print(f"Feedback queries: {feedback_needed}, Accuracy: {accuracy:.2%}, ITR: {itr:.1f} bits/min")
    return query_mask, itr

signals = np.random.dirichlet([1,1], size=(100,2))
coherence_test(signals)
