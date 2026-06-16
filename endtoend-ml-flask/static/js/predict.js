// Sample data from the user's request
const sampleData = {
    MedInc: 6.8,
    HouseAge: 27,
    AveRooms: 9.3333,
    AveBedrms: 0.971880,
    Population: 2401,
    AveOccup: 1.4,
    Latitude: 34,
    Longitude: -100
};

// Fill sample data button
document.getElementById('fillSampleBtn').addEventListener('click', function() {
    Object.keys(sampleData).forEach(key => {
        document.getElementById(key).value = sampleData[key];
    });
});

// Form submission
document.getElementById('predictForm').addEventListener('submit', async function(e) {
    e.preventDefault();
    
    // Hide previous results/errors
    document.getElementById('resultCard').style.display = 'none';
    document.getElementById('errorAlert').style.display = 'none';
    
    // Change button state
    const predictBtn = document.getElementById('predictBtn');
    predictBtn.disabled = true;
    predictBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Predicting...';
    
    // Collect form data
    const formData = {
        MedInc: parseFloat(document.getElementById('MedInc').value),
        HouseAge: parseInt(document.getElementById('HouseAge').value),
        AveRooms: parseFloat(document.getElementById('AveRooms').value),
        AveBedrms: parseFloat(document.getElementById('AveBedrms').value),
        Population: parseInt(document.getElementById('Population').value),
        AveOccup: parseFloat(document.getElementById('AveOccup').value),
        Latitude: parseFloat(document.getElementById('Latitude').value),
        Longitude: parseFloat(document.getElementById('Longitude').value)
    };
    
    try {
        // Make API request
        const response = await fetch('/api/predict/', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(formData)
        });
        
        const result = await response.json();
        
        if (response.ok && result.success) {
            // Show success result
            document.getElementById('predictionResult').textContent = '$' + result.data;
            document.getElementById('resultCard').style.display = 'block';
            
            // Scroll to result
            document.getElementById('resultCard').scrollIntoView({ 
                behavior: 'smooth', 
                block: 'center' 
            });
        } else {
            // Show error
            document.getElementById('errorMessage').textContent = result.error || 'Failed to predict';
            document.getElementById('errorAlert').style.display = 'block';
        }
    } catch (error) {
        // Show network error
        document.getElementById('errorMessage').textContent = 'Network error: ' + error.message;
        document.getElementById('errorAlert').style.display = 'block';
    } finally {
        // Reset button state
        predictBtn.disabled = false;
        predictBtn.innerHTML = '<i class="bi bi-graph-up me-1"></i>Predict Price';
    }
});

