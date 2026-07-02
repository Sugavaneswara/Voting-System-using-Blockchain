document.addEventListener('DOMContentLoaded', async function() {
    // Check if MetaMask is installed
    const provider = await detectEthereumProvider();

    if (provider) {
        // MetaMask is installed
        const loginBtn = document.getElementById('login-btn');

        loginBtn.addEventListener('click', async function() {
            try {
                // Request connection to MetaMask wallet
                await ethereum.request({ method: 'eth_requestAccounts' });
                console.log('Wallet connected successfully!');
                // Perform actions after successful connection, such as redirecting to a dashboard or fetching user data
            } catch (error) {
                console.error('Error connecting wallet:', error);
                // Handle error (e.g., show error message to user)
            }
        });
    } else {
        // MetaMask is not installed or not detected
        console.error('MetaMask not detected. Please install MetaMask to use this application.');
        // Handle scenario where MetaMask is not installed
    }
});
