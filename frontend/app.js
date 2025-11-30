// --- START OF FILE app.js ---

console.log("Zootopia Smart City System Loading...");

// Contract Addresses (Placeholders)
const CONTRACT_ADDRESSES = {
    cardManager: "0xCE9212eb6374097BF9BC29F12D708BfD32F18D62",
    cardToken: "0x044436936DE1316c54AcCe097d6e2F8FF044dae5",
    statementNFT: "0xCa6Bf716088598Df1181658E9dC3D7dB1a23A811",
    relayerRegistry: "0x08D66b4AC0C1960e10FD216D2D208C1e999B151B",
    governance: "0xb6920F13a99beC23b5aEf19E66295807e04CBeB6"
};

let web3;
let accounts = [];

// Initialize when page loads
document.addEventListener('DOMContentLoaded', function() {
    console.log("DOM Loaded - Initializing Zootopia Interface");
    initializeInterface();
    setupEventListeners();
});

function initializeInterface() {
    // Ensure dashboard is visible
    document.getElementById('dashboard').style.display = 'block';
    
    // Set initial connection status
    updateConnectionStatus(false);
}

function setupEventListeners() {
    document.getElementById('connectWallet').addEventListener('click', connectWallet);
    
    // Initialize demo data
    displayDemoCards();
}

async function connectWallet() {
    try {
        showLoading();
        
        if (typeof window.ethereum !== 'undefined') {
            web3 = new Web3(window.ethereum);
            
            // Request account access
            accounts = await window.ethereum.request({ 
                method: 'eth_requestAccounts' 
            });
            
            updateConnectionStatus(true);
            showNotification('Wallet Connected Successfully', 'success');
            
            // Update wallet display with truncated address
            const shortAddress = `${accounts[0].substring(0, 6)}...${accounts[0].substring(38)}`;
            document.getElementById('walletAddress').textContent = shortAddress;
            document.getElementById('connectWallet').textContent = "Connected";
            
        } else {
            showNotification('MetaMask not detected. Please install it.', 'error');
        }
    } catch (error) {
        console.error('Error connecting wallet:', error);
        showNotification('Connection failed: ' + error.message, 'error');
    } finally {
        hideLoading();
    }
}

function updateConnectionStatus(connected) {
    const statusElement = document.getElementById('connectionStatus');
    const statusText = document.getElementById('statusText');
    
    if (connected) {
        // Adds the green light effect defined in CSS
        statusElement.classList.add('status-connected');
        statusText.textContent = 'System Online | Secured';
    } else {
        statusElement.classList.remove('status-connected');
        statusText.textContent = 'System Disconnected';
    }
}

function displayDemoCards() {
    const cardsList = document.getElementById('cardsList');
    
    // Using the 'action-card' class from your new CSS so it matches the design
    cardsList.innerHTML = `
        <div class="action-card">
            <div style="display:flex; justify-content:space-between; margin-bottom:1rem;">
                <h3>Identity Card #8921</h3>
                <span style="color:var(--success); font-size:0.8rem; border:1px solid var(--success); padding:2px 8px; border-radius:10px;">ACTIVE</span>
            </div>
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:0.5rem; font-size:0.9rem; color:var(--text-muted);">
                <div><span>Owner:</span> 0x742...39a</div>
                <div><span>Daily Limit:</span> 50 ZOO</div>
                <div><span>Monthly:</span> 1000 ZOO</div>
                <div><span>Status:</span> Verified</div>
            </div>
        </div>
    `;
}

// --- Interaction Functions ---

async function registerCompany() {
    const address = document.getElementById('companyAddress').value;
    if (!address) {
        showNotification('Input Required: Company Address', 'warning');
        return;
    }
    showLoading();
    setTimeout(() => {
        showNotification(`Entity ${address.substring(0,6)}... authorized.`, 'success');
        document.getElementById('companyAddress').value = '';
        hideLoading();
    }, 1000);
}

async function issueCard() {
    const employee = document.getElementById('employeeAddress').value;
    if (!employee) {
        showNotification('Input Required: Employee Address', 'warning');
        return;
    }
    showNotification(`Card issued to ${employee.substring(0,6)}...`, 'success');
}

async function stakeTokens() {
    const amount = document.getElementById('stakeAmount').value;
    if (!amount) {
        showNotification('Input Required: Stake Amount', 'warning');
        return;
    }
    showNotification(`${amount} ETH staked to Vault.`, 'success');
}

async function authorizeTransaction() {
    showNotification('Transaction Authorized on Blockchain.', 'success');
}

async function settleTransaction() {
    showNotification('Ledger Settled Successfully.', 'success');
}

async function freezeCard() {
    const action = document.getElementById('freezeAction').value === 'true' ? 'Frozen' : 'Unfrozen';
    showNotification(`Card Status Updated: ${action}`, 'success');
}

// --- UI Utility Functions ---

function showLoading() {
    // Removes the 'hidden' class to show the flexbox overlay
    document.getElementById('loadingSpinner').classList.remove('hidden');
}

function hideLoading() {
    // Adds the 'hidden' class to hide it
    document.getElementById('loadingSpinner').classList.add('hidden');
}

function showNotification(message, type = 'info') {
    // Create a temporary notification banner
    const notification = document.createElement('div');
    
    // Style based on type (using colors from your CSS variables)
    let bgStyle = 'background: var(--primary-gradient);';
    if(type === 'error') bgStyle = 'background: linear-gradient(135deg, #ff9966, #ff5e62);';
    if(type === 'success') bgStyle = 'background: linear-gradient(135deg, #56ab2f, #a8e063);';
    
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        ${bgStyle}
        color: white;
        padding: 1rem 2rem;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        z-index: 10000;
        font-family: 'Poppins', sans-serif;
        animation: slideIn 0.3s ease-out;
    `;
    
    notification.textContent = message;
    document.body.appendChild(notification);
    
    // Remove after 3 seconds
    setTimeout(() => {
        notification.style.opacity = '0';
        notification.style.transform = 'translateX(100%)';
        notification.style.transition = 'all 0.3s ease';
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// Add simple animation style for notifications
const styleSheet = document.createElement("style");
styleSheet.innerText = `
    @keyframes slideIn {
        from { transform: translateX(100%); opacity: 0; }
        to { transform: translateX(0); opacity: 1; }
    }
`;
document.head.appendChild(styleSheet);