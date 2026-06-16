// Sample data for each cluster
const clusterSamples = {
    0: {
        // Cluster 0 - Careful Spenders
        Age: 35,
        AnnualIncome: 10,
        SpendingScore: 10
    },
    1: {
        // Cluster 1 - Sensible Customers
        Age: 32,
        AnnualIncome: 95,
        SpendingScore: 90
    },
    2: {
        // Cluster 2 - Target/VIP Customers
        Age: 25,
        AnnualIncome: 25,
        SpendingScore: 85
    },
    3: {
        // Cluster 3 - Potential Customers
        Age: 40,
        AnnualIncome: 90,
        SpendingScore: 20
    }
};

// Cluster descriptions based on K-Means visualization
const clusterInfo = {
    0: {
        name: "Careful Spenders",
        color: "bg-purple",
        description: "This customer belongs to the Careful Spenders segment. Low to medium income with low to medium spending score. They are price-conscious and careful with their budget. Marketing strategy: Value propositions, discounts, and budget-friendly offers."
    },
    1: {
        name: "Target Customers (VIP)",
        color: "bg-primary",
        description: "This customer belongs to the Target Customers (VIP) segment. High income with high spending score. They are your most valuable customers who can afford premium products. Marketing strategy: Premium products, exclusive offers, personalized services, and VIP treatment."
    },
    2: {
        name: "Sensible Customers",
        color: "bg-success",
        description: "This customer belongs to the Sensible Customers segment. Low to medium income but high spending score on selected items. They spend wisely on things they value. Marketing strategy: Quality products at competitive prices, loyalty programs, and targeted promotions."
    },
    3: {
        name: "Potential Customers",
        color: "bg-warning",
        description: "This customer belongs to the Potential Customers segment. High income but low spending score. They have purchasing power but are selective in their spending. Marketing strategy: Quality-focused marketing, investment products, exclusive memberships, and building trust through premium services."
    }
};

// Auto-fill when cluster is selected from dropdown
document.getElementById('clusterSampleSelect').addEventListener('change', function() {
    const selectedCluster = this.value;
    
    if (selectedCluster !== '') {
        const dataToFill = clusterSamples[selectedCluster];
        
        // Fill the form with selected cluster sample data
        Object.keys(dataToFill).forEach(key => {
            document.getElementById(key).value = dataToFill[key];
        });
    }
});

// Form submission
document.getElementById('clusterForm').addEventListener('submit', async function(e) {
    e.preventDefault();
    
    // Hide previous results/errors
    document.getElementById('resultCard').style.display = 'none';
    document.getElementById('errorAlert').style.display = 'none';
    
    // Change button state
    const clusterBtn = document.getElementById('clusterBtn');
    clusterBtn.disabled = true;
    clusterBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Analyzing...';
    
    // Collect form data
    const formData = {
        Age: parseInt(document.getElementById('Age').value),
        AnnualIncome: parseInt(document.getElementById('AnnualIncome').value),
        SpendingScore: parseInt(document.getElementById('SpendingScore').value)
    };
    
    try {
        // Make API request
        const response = await fetch('/api/cluster/', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(formData)
        });
        
        const result = await response.json();
        
        if (response.ok && result.success) {
            // Get cluster number
            const clusterNum = result.data;
            const cluster = clusterInfo[clusterNum] || clusterInfo[0];
            
            // Update badge
            const clusterBadge = document.getElementById('clusterBadge');
            clusterBadge.textContent = `Cluster ${clusterNum}`;
            clusterBadge.className = `badge rounded-pill fs-3 px-4 py-3 ${cluster.color}`;
            
            // Update description
            document.getElementById('clusterDescText').textContent = cluster.description;
            
            // Show result
            document.getElementById('resultCard').style.display = 'block';
            
            // Scroll to result
            document.getElementById('resultCard').scrollIntoView({ 
                behavior: 'smooth', 
                block: 'center' 
            });
        } else {
            // Show error
            document.getElementById('errorMessage').textContent = result.error || 'Failed to cluster';
            document.getElementById('errorAlert').style.display = 'block';
        }
    } catch (error) {
        // Show network error
        document.getElementById('errorMessage').textContent = 'Network error: ' + error.message;
        document.getElementById('errorAlert').style.display = 'block';
    } finally {
        // Reset button state
        clusterBtn.disabled = false;
        clusterBtn.innerHTML = '<i class="bi bi-diagram-3 me-1"></i>Find Cluster';
    }
});

