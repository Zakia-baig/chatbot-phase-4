## Commands for External Access:

1.  **Run `minikube tunnel`:**
    Open a **new terminal window** and execute the following command. Keep this terminal open as `minikube tunnel` runs indefinitely to maintain the connection.
    ```bash
    minikube tunnel
    ```
    You might be prompted for administrator privileges to establish the tunnel.

2.  **Update your hosts file:**
    Add the following line to your hosts file. The location of the hosts file varies by operating system:
    *   **Windows:** `C:\Windows\System32\drivers\etc\hosts`
    *   **Linux/macOS:** `/etc/hosts`

    ```
    127.0.0.1 chatbot.local
    ```

3.  **Access the application in your browser:**
    After `minikube tunnel` is running and your hosts file is updated, open your web browser and navigate to:
    ```
    http://chatbot.local
    ```

## Final Verification Checklist:

*   [ ] `minikube tunnel` is running in a separate terminal.
*   [ ] The line `127.0.0.1 chatbot.local` has been added to your system's hosts file.
*   [ ] You can access the frontend application by navigating to `http://chatbot.local` in your web browser.
*   [ ] The frontend successfully communicates with the backend, displaying data or responding to interactions.
